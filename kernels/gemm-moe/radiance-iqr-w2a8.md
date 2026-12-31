---
title: "radiance libgfx1030 GEMM/MoE — nt_bias decode, i8v NT loads, IQR WPE=8, nt_f32 rewrite"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_bias.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_fp8a8.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_iqr.hip
---

# radiance libgfx1030 GEMM/MoE — tip `8a2249d1`

GEMM and MoE HIP/ISA delta for radiance `libgfx1030` from `eff4f5a8254144088b8dc09e7aa5e664c522762d` to `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

## `gemm_nt_bias` `M <= 16` decode (PR #118)

`r2d_gemm_nt_bias_decode_kernel` is `__launch_bounds__(256)`. Host gate: `M <= 16`, `lda`/`ldw` multiples of 8, 16-byte aligned pointers. `MT` 1 and 2 use no A LDS; `MT` 4/8/16 stage `sA[MT][256]`. Inner product is `r2d_fdot2_f32_bf16` (bf16 widen + two `fmaf`). Weights are nontemporal. The first weight tile is loaded before `r2d_chain_wait`. Prefill kernel stays `(2 * WN * 32)` `waves_per_eu(4, 8)` and uses packed `__builtin_amdgcn_fdot2`.[^f-bias]

## `gemm_nt_f32` rewrite (PR #118)

*(Historical, `eff4f5a8`)* Decode was `gemm_nt_f32_decode8x8_kernel` `(64)` with LDS tiles.

Head: `gemm_nt_f32_decode_kernel` `(128)`, comment zero LDS, `M=1..8`; tiled `(256)` with `sx[16][64]` + `sw[16][64]`; narrow fallback `(32)`. Still `fmaf` + `r2d_wave_sum`. Comment-only: `VGPR <= 128`, `PRIV = 0`.[^f-f32]

## i8v NT loads and pre-chain prefetch

`r2d_gemm_i8v_kernel` stays `(512)`. Head `ld_w` always uses `address_space(1)` nontemporal loads. `658080f97e` gated that on `MR >= 5`; `bac913be` made it unconditional. The D=2 weight ring is issued before `r2d_chain_wait`. Inner product is `sdot4`. Large cold matrices (`N * K >= 4500000`) pick a longer SK walk (192 or 256).[^f-i8v][^c-nt]

`81af3ca8` also prefetches static weights before chain wait in bf16 GEMV (`r2d_gemm_bf16_nt_m16.hip`) and `kv_absorb`.[^c-pf]

## IQR gated-m1 `WPE` and TP8 gates

128-row prefill is unchanged: `(256)` `(4, 6)`, comment `~37,888 B` LDS.[^f-iqr]

Gated-m1 default `WPE` is 8. Bound is `KW * 2 * 32` (128 or 256). `6afb38ab` lets `m1_fast` fire when `skip_tail` is set and `T <= 8 * top_k`, and gates `moe_gemm_q_iqr_gated` `M <= 8` on `c.n_expert_all >= 256` rather than rank-local `co.len`.[^f-m1][^c-tp8]

w2a8 `KU = MT <= 4 ? 8 : 2` is unchanged.[^f-w2]

## Router fused scatter (PR #118)

`router_sigmoid_gemv_scatter_kernel` `(256)`; `router_sigmoid_gemm_scatter_kernel` `(512)`. Both prefetch static router weights before `r2d_chain_wait_vec`. Comment LDS `<= 9.3 KiB` on the small-T GEMV form is comment-only.[^f-router]

## HC decode, GLP, CAST, weight cache

`hcf_dsum_dec1_kernel` stays `(128)`. For `lr == 320 && rows <= 16`, `MR == 1` may fuse into `hcf_up_mix_quant_dec1` `(256)`.[^f-dsum]

HcWCache hit still launches `hcf_plane_pair_i8_kernel` with grid `nup_blk + ndn_blk` and 256 threads.[^f-hit]

`hc_glp_kernel` `(256)` lands with PR #49. CAST kernels in `r2d_hc_bf16.hip` use the same 256-thread bound (PR #59).[^f-glp]

`RADIANCE_HC_W_CACHE`, `RADIANCE_HC_PF_I8` and `RADIANCE_IQR_W_CACHE` remain on unless the value starts with `0`. Headroom is fixed at 128 MiB; `RADIANCE_HC_W_CACHE_HEADROOM_MIB` is gone.[^f-env][^c-headroom]

MXFP4 `a_group` accepts 32 or 128 (PR #123). Prefill/decode kernels stay `(128)`.[^f-mx]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| `gemm_nt_bias` `M <= 16` decode `(256)` | radiance | **Take** | **Now** |
| `gemm_nt_f32` decode `(128)` zero-LDS | radiance | **Take** | **Now** |
| i8v NT loads for every `MR`, prefetch before chain wait | radiance | **Take** | **Now** |
| IQR gated-m1 `WPE = 8` and TP8 `n_expert_all` gate | radiance | **Take** | **Now** |
| Fixed 128 MiB HcWCache headroom | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Pre-chain weight prefetch as an idea | hix2 | **Import** | **Later** |
| `decode8x8` `(64)` | radiance | **Leave** | **Dead** |
| Comment timings and comment-only VGPR | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b). Base [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^f-bias]: `libgfx1030/r2d_gemm_nt_bias.hip` L33-L34, L54-L55, L198-L247, L325-L340 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_bias.hip#L203-L247
[^f-f32]: `libgfx1030/r2d_gemm_nt_f32.hip` L8, L27-L32, L125-L136, L254-L256 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_f32.hip#L27-L32
[^f-i8v]: `libgfx1030/r2d_gemm_fp8a8.hip` L966-L974, L1003-L1007, L1108, L1158-L1160 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_fp8a8.hip#L966-L1007
[^c-nt]: [`658080f97e3545e87cb0b5f942a37358ae5258de`](https://github.com/opengfx1030/radiance/commit/658080f97e3545e87cb0b5f942a37358ae5258de) then [`bac913be240dfb0f958d61df6c32adc2de5f0e9e`](https://github.com/opengfx1030/radiance/commit/bac913be240dfb0f958d61df6c32adc2de5f0e9e).
[^c-pf]: [`81af3ca8be1f3b77e404656cc011aa18ce9d1858`](https://github.com/opengfx1030/radiance/commit/81af3ca8be1f3b77e404656cc011aa18ce9d1858).
[^f-iqr]: `libgfx1030/r2d_moe_iqr.hip` L1529-L1533 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_iqr.hip#L1532-L1533
[^f-m1]: same file L2230-L2233, L2469-L2474. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_iqr.hip#L2230-L2233
[^c-tp8]: [`6afb38abc07db14dd4bf84e78592a658ad4404ab`](https://github.com/opengfx1030/radiance/commit/6afb38abc07db14dd4bf84e78592a658ad4404ab). Head `r2d_moe_iqr.hip` L2139 and `arch/common/rad_block_moe_q.h` L2421 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`.
[^f-w2]: `libgfx1030/r2d_gemm_w2a8_nt.hip` L274 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_w2a8_nt.hip#L274
[^f-router]: `libgfx1030/r2d_router_scatter.hip` L212, L220, L237-L245, L357, L371-L374 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_router_scatter.hip#L212-L245
[^f-dsum]: `libgfx1030/r2d_hc_read.hip` L3589-L3590, L4718-L4738 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L4718-L4738
[^f-hit]: same file L4284-L4285. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L4284-L4285
[^f-glp]: `libgfx1030/r2d_hc_bf16.hip` L266-L267, L594-L595 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_bf16.hip#L266-L267
[^f-env]: `libgfx1030/r2d_hc_read.hip` L1569-L1579 and `r2d_gemm_iqr_impl.h` L144-L145 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L1574-L1579
[^c-headroom]: [`6afb38abc07db14dd4bf84e78592a658ad4404ab`](https://github.com/opengfx1030/radiance/commit/6afb38abc07db14dd4bf84e78592a658ad4404ab). Base `eff4f5a8` used `(256ull << 20)`.
[^f-mx]: `libgfx1030/r2d_moe_mxfp4.hip` L186-L190, L1043-L1044 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_mxfp4.hip#L1043-L1044

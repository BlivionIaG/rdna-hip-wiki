---
title: "Host-mapped memory over PCIe UVA: Engram INT8 tables and QSA KV mirror (gfx1030) — dest `01ff11c8`"
updated: 2026-12-03
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/pull/253
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/utils/torch_utils.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/cuda_view.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env
  - https://github.com/fgroo/NoTensorStrata
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/pull/254
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/docs/rdna2/tuning.md
---
# Host-mapped memory over PCIe UVA (Engram INT8 tables, QSA KV mirror)

How the Hy4-flash Engram lookup reads host-pinned INT8 rows across PCIe from a gfx1030 kernel. Kernel and occupancy context is on [kernels/models/hy4-flash-hip.md](../../kernels/models/hy4-flash-hip.md). Up: [interconnect/](README.md)

Read at dest `8b61c6ae` on 2026-12-02. This is a code reading: no bandwidth or latency was measured, and no PR number is copied here.[^c-8b61]

## Where the table lives

- `FlashEmbedding` allocates each TP rank's row range `[vocab_start, vocab_end)` as `torch.empty(..., device="cpu", pin_memory=True)` when `EngramConfig.cpu_offload` (default **True**). The per-row scale (`weight_scale_inv`, fp16) is pinned the same way.[^eng-alloc][^eng-cfg]
- The device pointer comes from `get_accelerator_view_from_cpu_tensor` → `get_cuda_view_from_cpu_tensor` → `cudaHostGetDevicePointer` (hipified). The kernel then dereferences host memory directly, with no copy.[^eng-view][^cuda-view]
- Hy4 Engram rejects `dp_shared_memory=True`, `embedding_across_dp` and `disk_offload`, so each DP replica has private tables. It does not take the THP path that `EngramConfig.use_thp` describes for other models.[^eng-dp]
- **Fine vs coarse grain.** The PR sets no allocation flag; it inherits torch's pinned host allocator. Per [hip-craft.md](../hip-craft/hip-craft.md) §3.3 (memory-type table), `hipHostMalloc` default is **fine-grained** system memory and `hipHostMallocNonCoherent` is coarse-grained. Which flag torch 2.12 / ROCm 7.14 passes was not traced, so treat L2 caching of these rows as **unknown**.[^eng-alloc]
- The recipe exports `HSA_FORCE_FINE_GRAIN_PCIE=1`. On this wiki that knob is documented for RCCL P2P ([rccl-p2p.md](rccl-p2p.md) §2.7); its effect on host-pinned UVA reads is not documented here.[^recipe]

## Access pattern (`engram_uva_lookup_dequant_norm_kernel`)

- **Grid / block.** `grid(local_cols, num_tokens)`, one wave32 per (token, local hash column), `__launch_bounds__(32)`, 0 LDS.[^eng-k]
- **Per wave.** One `int32` hash read (VRAM). If the row is local, one fp16 scale read **from host**, then the row: for `dim = 96` (768 / 8 heads) each lane loads bytes `d = lane, lane+32, lane+64`. That is three VMEM byte loads per lane, each wave instruction covering 32 contiguous bytes, for 96 B per row in total.[^eng-k][^eng-dim]
- **Coalescing.** Contiguous within a row; rows are hash-random, so there is no cross-wave locality except repeated hashes. Each lookup is an independent ~96 B + 2 B host read. The wave has to see both before the RMSNorm `warp_reduce_sum`.[^eng-k]
- **Single pass.** For `dim ≤ 256` the dequantized values stay in 8 registers per lane, so the host row is read **once**. The `dim > 256` branch reads it twice (sum of squares, then output).[^eng-k]
- **Cache policy bits.** None: no `__builtin_nontemporal_load`, no `glc`/`slc`/`dlc` intrinsics, no `__builtin_amdgcn_*` loads. The loads go through the compiler's default path.[^eng-k]
- **Misses.** `h < 0` (dead / visual / pad) or a row outside this rank's range writes zeros without touching host memory.[^eng-k]
- **Occupancy.** ≤ 34 VGPR (PR #253 range for the Engram kernels, ROCm 7.14) → 16 waves/SIMD; with no LDS the slot cap (64 single-wave WGs per WGP) binds. That is the right shape for hiding PCIe latency: many small independent waves.[^pr253]

## QSA KV host mirror (dest `01ff11c8`)

PR #254 (`3a9a20c9`) adds a second kernel family that dereferences host memory from the GPU: the Qwen4Exp QSA KV mirror. It is **opt-in** (`qsa_kv_resident_tokens`, default 0). Kernel occupancy is on [qwen4exp-flash-next-hip.md](../../kernels/models/qwen4exp-flash-next-hip.md). This is a code reading at `01ff11c8`, checked 2026-12-03; nothing was measured.[^c-01ff11c8-e]

| Question | At `01ff11c8` |
|---|---|
| Allocation | Single rank: `hipHostMalloc(&p, n, hipHostMallocMapped)` + `hipHostGetDevicePointer`, zeroed, wrapped by `torch::from_blob` with `hipHostFree` as deleter. Replicated KV heads (for example TP 4 with 2 KV heads → pairs): the leader does `memfd_create` + `ftruncate`, and each rank does `mmap(MAP_SHARED)` + `hipHostRegister(hipHostRegisterMapped)` + `hipHostGetDevicePointer`. The fd goes to followers over an abstract AF_UNIX socket with `SCM_RIGHTS`. Fallback is 1 (no sharing) without `os.memfd_create` or the op, at TP 1, multi-node, or when TP is not a multiple of the KV head count.[^01f-e-alloc][^01f-e-memfd] |
| Fine vs coarse | `hipHostMallocMapped` without `Coherent` / `NonCoherent` is the **default = fine-grained** row of [hip-craft.md](../hip-craft/hip-craft.md) §3.3. The `hipHostRegister` path is not in that table; treat its grain as **unknown** until `rocminfo` / the allocator is checked. The doc row says the feature **requires** `HSA_FORCE_FINE_GRAIN_PCIE=1` and `HSA_ENABLE_SDMA=0`. Code does not check either one. `flashnext-mtp2` and the other Flash-Next recipes already set both.[^01f-e-doc] |
| Cache bits | Plain C++ loads and stores through `kv_v16` (`uint4`) pointers. No `__builtin_nontemporal_*`, `glc`, `slc` or `dlc`, so any bypass comes from the page's memory type, not the ISA. |
| Coalescing | Miss copy: one wave per 4096-token HMA block, lane-strided 16-B loads, 4 in flight per lane. Stage copy: flat grid-stride 16-B vectors over the compacted block list. Prefill write: one 160-B record per head as 10 contiguous 16-B stores staged through LDS. PR author: this was 10.9× faster than 4-B writes over fine-grained PCIe.[^01f-e-pr] |
| Sync | Stage prefetch runs on one `_stage_stream`. For each layer: record `_ev_attn_done[i]` on compute, the side stream waits, `qsa_kv_stage_copy_rdna2`, record `_ev_copy_done[next]`; compute waits on it before attention. The single 1-layer stage buffer is reused at offset 0, and the attn-done wait is what keeps layer i+1's copy from overwriting layer i's stage while attention still reads it. The last trunk layer does not prefetch MTP drafts, so the side stream is idle before a FULL cudagraph replay. Decode resolve and miss copy run on the current stream and are graph-recordable.[^01f-e-sync] |
| Host-RAM accounting | The PR body says KFD charges each rank's userptr mapping against its 15/16 `MemTotal` cap even when the memfd is shared. `estimate_qsa_kvstream_budget` models that. Author's claim, not checked here.[^01f-e-pr] |
| Arch | Gate is `on_gfx10x()` + op present. No device-side arch guard. |

## Take / Leave

| Verdict | What |
|---|---|
| **Take** (Later) | Widen the row read: 96 INT8 B = 24 lanes × `dword`, or 6 lanes × `uint4`. That cuts three byte-load instructions per lane to one (or a fraction of a wave). It does not change bytes over PCIe; it changes VMEM issue count and how requests are formed. Measure before claiming any PCIe effect. |
| **Take** (Later) | Pin the allocation flag explicitly (`hipHostMalloc` fine vs `NonCoherent`) and record what `rocminfo` / the allocator reports, so the cache behaviour stops being "unknown". |
| **Take** (Later, idea) | NoTensorStrata's 2026-12-01 note reports that hugetlb backing (`vm.nr_hugepages`) for a ~40 GB host-RAM expert bank stopped KFD evicting the GPU under desktop load (their RX 6800 box, numbers not checked).[^nts] PR #253 separately reports `evicted_ms=+0` on its cells.[^pr253] It is worth a probe if Engram tables ever share a host with other pinned users. |
| **Leave** | Any GB/s or latency figure: none was measured on our box for this path. |

## Sources

[^c-8b61]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (#253), 2026-12-02 13:57 Europe/Paris.
[^eng-alloc]: `pin_memory=True` storage and shard realloc @ `8b61c6ae`: [vllm/models/hy_v4_flash/amd/engram.py:199-232](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L199-L232), [L286-L293](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L286-L293).
[^eng-cfg]: `EngramConfig.cpu_offload: bool = True`, `use_thp` doc @ `8b61c6ae`: [vllm/config/engram.py:37-67](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/config/engram.py#L37-L67).
[^eng-view]: `uva_tensors()` @ `8b61c6ae`: [vllm/models/hy_v4_flash/amd/engram.py:307-321](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L307-L321); [vllm/utils/torch_utils.py:905-926](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/utils/torch_utils.py#L905-L926).
[^cuda-view]: [csrc/cuda_view.cu:15-68](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/cuda_view.cu#L15-L68) (`cudaHostGetDevicePointer`).
[^eng-dp]: [vllm/models/hy_v4_flash/amd/engram.py:339-354](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L339-L354).
[^eng-k]: [csrc/rocm/rdna/hy4/engram_rdna2.cu:153-272](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L153-L272); launch `grid(local_cols, num_tokens)`, `block(32)` [L403-L404](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L403-L404).
[^eng-dim]: `engram_n_embed_per_ngram = 768`, `engram_n_head_per_ngram = 8` defaults: [vllm/models/hy_v4_flash/configs.py:57-64](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/configs.py#L57-L64); kernel comment "Engram head_dim=96" [engram_rdna2.cu:195-197](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L195-L197).
[^recipe]: [tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env:90](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env#L90).
[^pr253]: PR [#253](https://github.com/opengfx1030/vllm-rdna/pull/253) body: Engram kernels "17–34 VGPR, 26–57 SGPR, 0–368B LDS, 0 spills" (author, ROCm 7.14); `evicted_ms=+0` claim. Not reproduced.
[^nts]: fgroo/NoTensorStrata README / notes at [`c08d2d15`](https://github.com/fgroo/NoTensorStrata/commit/c08d2d1504bcbb03d38cca8ece14e0e46f2c122c) (2026-12-02 RDNA2 sweep).
[^c-01ff11c8-e]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^01f-e-alloc]: `alloc_mapped_host_kv_rdna2` [qsa_kvstream_rdna2.cu:1138-1160](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1138-L1160); `map_fd_host_kv_rdna2` [qsa_kvstream_rdna2.cu:1176-1210](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1176-L1210).
[^01f-e-memfd]: replica factor and memfd / `SCM_RIGHTS` exchange [qsa_kvstream.py:160-260](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py#L160-L260).
[^01f-e-doc]: [tuning.md](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/docs/rdna2/tuning.md) (`qsa_kv_resident_tokens` row); recipe e.g. [flashnext-mtp2.env:66-67](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/tools/rdna/recipes/flashnext-mtp2.env#L66-L67).
[^01f-e-pr]: PR [#254](https://github.com/opengfx1030/vllm-rdna/pull/254) body (author): prefill store `6,343.9 µs → 581.7 µs` LDS-coalesced; KFD 15/16 `MemTotal` note. Not reproduced.
[^01f-e-sync]: [qsa_kvstream.py:504-507](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py#L504-L507), [qsa_kvstream.py:660-716](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py#L660-L716); copy kernels [qsa_kvstream_rdna2.cu:1031-1095](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1031-L1095).

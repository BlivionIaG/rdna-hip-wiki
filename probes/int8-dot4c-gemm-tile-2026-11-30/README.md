# Probe: unixyo/rdna2-diffusion-sage-hip INT8 `v_dot4c` GEMM tile — gfx1030 codegen metadata (2026-11-30)

This probe backs [kernels/gemm-moe/int8-dot4c-gemm-tile.md](../../kernels/gemm-moe/int8-dot4c-gemm-tile.md). It is codegen only: no V620 run and no timing.

- Source: https://github.com/unixyo/rdna2-diffusion-sage-hip @ `6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8`, unmodified. `src/` is byte-identical at main `079c5475b83ec17a1e3f8bfcb432a1f84a42628b`.
- Toolchain (`toolchain.txt`): Debian `hipcc`, HIP 5.7.31921-0, Debian clang 17.0.6. This is **not** the ROCm 7.14.0 dest pin.

## Commands

```bash
git clone https://github.com/unixyo/rdna2-diffusion-sage-hip.git sage
git -C sage checkout 6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8
git -C sage diff --stat 6d18f864 079c5475 -- src/ README.md   # empty
git -C sage ls-tree --name-only 6d18f864 experiments/          # no v4_gemm/
mkdir build && cd build
hipcc --version | head -2 > toolchain.txt
hipcc --offload-arch=gfx1030 -O3 -c -save-temps ../sage/src/rdna2_diffusion.hip -o diff.o   # ~45 s; includes the three v4 .inc files
S=rdna2_diffusion-hip-amdgcn-amd-amdhsa-gfx1030.s
python3 parse.py $S > meta.txt                                  # .vgpr_count/.sgpr_count/.group_segment_fixed_size/spills per GEMM kernel
rg "<false, false, false, false" meta.txt | sed 's/ priv=0 vspill=0 sspill=0//; s/(signed char.*//' | sort -k7 > meta-base.txt
awk '{print $1,$2,$3,$4,$5,$6,$7,$8}' meta.txt | sort | uniq -c > meta-all-summary.txt
python3 isa.py $S "<false, false, false, false, 64, 0, 4, true>" "<false, false, false, false, 64, 0, 1, false>" \
  "<false, false, false, false, 64, 0, 2, false>" "prefetch_v4<false, false, false, false" \
  "wide_v4<false, false, false, false" "lds_only_v4<false, false, false, false" > isa-census.txt
rg -c "amdhsa_workgroup_processor_mode 1" $S; rg -c "\.amdhsa_kernel " $S   # 229 / 229
rg -o "v_dot4\w*" $S | sort | uniq -c                            # 32256 v_dot4c_i32_i8_e32, no VOP3P v_dot4_i32_i8
rg -c "spill_count: +[1-9]" $S                                   # no match (0 spills)
```

## Files

| File | What |
|---|---|
| `parse.py` | Dumps `amdhsa.kernels` metadata (VGPR, SGPR, LDS, private, spills, WG size, wave size) for `sdot4` / split-K kernels, demangled |
| `isa.py` | Per-kernel opcode census between `_Z…:` and `.Lfunc_end` (`v_dot4c`, `ds_*`, `global_load_dwordx4`, `s_barrier`, `buffer_gl0_inv`, …) |
| `meta-base.txt` | Metadata for the `<false,false,false,false>` (no scalar-B, no bias, no residual, fused FMA) instantiations |
| `meta-all-summary.txt` | Distinct (VGPR, SGPR, LDS, …) tuples across all 213 GEMM/split-K instantiations |
| `isa-census.txt` | Opcode counts for representative variants |
| `wgp-mode-count.txt` | WGP-mode kernel count vs total kernels |
| `toolchain.txt` | `hipcc --version` |

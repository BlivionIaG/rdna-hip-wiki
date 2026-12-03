# Probe: bit-identical wave32 reductions (DPP / permlanex16 vs `__shfl_xor`) on gfx1030, 2026-12-03

Page: [silicon/occupancy/dpp-bitwise-reduce-order.md](../../silicon/occupancy/dpp-bitwise-reduce-order.md)

- `reduce_probe.hip`: one kernel `k` (256 threads, `NV=4` floats per lane, lane 0 of each wave stores). `-DVARIANT=` selects the reduction:
  `0` warp_sum through the hipcc 5.7.1 `__shfl_xor` body (bounds select + `ds_bpermute`); `1` the current rocm-systems body (`__builtin_amdgcn_wave_shuffle` when available);
  `2` Strata `exp_dpp_sum32` (patch 0008); `3` the same order all-VALU (`permlanex16`, `row_xmask:8`, `row_xmask:4`, `quad_perm 0x4E`, `0xB1`); `4` as 3 with `row_ror:8` for xor 8;
  `5` ascending `row_xmask 1,2,4,8` + `permlanex16` (different grouping); `6` `__shfl_down` tree; `7` as 3 with `mov_dpp(bound_ctrl=1)` and `permlanex16(old=v)`;
  `8` warp_sum through a raw lane-xor helper without the bounds select; `10` / `11` the max versions of 0 / 3.
- `hip_real.hip`: `__shfl_xor` / `__shfl_down` warp sums with the real Debian HIP 5.7.1 headers (`hipcc`).
- `has_ws.hip`: does the compiler define `__builtin_amdgcn_wave_shuffle`.
- `ce_run.py` / `stats.py`: Compiler Explorer compiles and the per-kernel counters in `results.txt` (instructions between `k:` and `s_endpgm`, `ds_bpermute`, `ds_swizzle`, `s_waitcnt lgkmcnt`, DPP, `v_permlanex16`, `v_cndmask`, `; NumVgprs`, `; Occupancy`).
- `order_model.c` / `order_model.out`: host IEEE-754 binary32 model of the lane-pairing ORDER only (RNE, no FMA contraction). It is not a silicon run; NaN payloads and the GPU denormal mode are not modelled.
- No GPU on the box: nothing here was executed on gfx1030.

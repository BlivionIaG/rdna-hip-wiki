# Probe: in-thread replay of rocBLAS gemvt_warp_reduce order (2026-12-04)

- `mix_probe.hip`: `mix_attn_f32` copied verbatim from sixvolts/llama-navi21-furnace
  `4b69b090cb64e2804b58819740a056d6960d5f91` `ggml/src/ggml-cuda/mixprep.cu` L93-L326, with one change:
  a template int `OO` forces `out_order` at compile time (`OO = -1` keeps the shipped runtime branch).
  Shims for `warp_reduce_sum/max`, `ggml_cuda_mad`, and the args struct follow `common.cuh` at the same SHA.
  `gemvt_wr_replica` is a hand replica of rocBLAS `rocblas_gemvt_warp_reduce_kernel<NB=256>` (calc + `rocblas_dot_block_reduce<32,256>`)
  at ROCm/rocm-libraries tag rocm-7.1.1 (`f322e9ab6100cc638959e2caf636043faec9124e`). It is not rocBLAS's own build.
- `results.txt`: compiler metadata from `--save-temps` `.s` (NumVgprs, NumSgprs, LDSByteSize, ScratchSize, Occupancy)
  (parse.py) plus counts of `ds_*`, `ds_bpermute|ds_swizzle`, `v_add_f32`, fma/mac ops. Compiler: Debian hipcc 5.7.1 / clang 17.0.6, `-O3 --offload-arch=gfx1030`.
- `out_order2_S3_tail.s`: the output tail of `mix_attn_f32<256,3,1,2>`: 3 `v_mul` + 3 `v_fma ..., 0` + 3 `v_add_f32 0, x` + 2 `v_add_f32`, then the store.
- `order_model.c` / `.out`: host binary32 model (200,000 trials per S, 4 input distributions incl. -0 and underflowing products).
  It models the rocBLAS 256-thread, two-stage `__shfl_down` tree (out-of-range source returns its own value) against the furnace replay,
  a 32-lane xor butterfly with one product per lane, and a sequential fma chain. It models order only. It is not silicon and does not model the denormal mode.

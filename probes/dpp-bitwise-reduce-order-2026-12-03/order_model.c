// Host model of wave32 reduction ORDER (not silicon): which lane groupings give the same float bits as warp_sum.
// Each step: v[l] = op(v[l], v[partner(l)]) evaluated for all lanes from the previous step's values (SIMT semantics).
// IEEE binary32, round-to-nearest-even, -ffp-contract=off. NaN payloads and GPU denormal mode are not modelled.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef float (*op_t)(float, float);
static float add_own_partner(float a, float b) { return a + b; }   // warp_sum: v += shfl(v)  -> own + partner
static float add_partner_own(float a, float b) { return b + a; }   // v_add_f32_dpp vD, vS, vS: DPP(src0)=partner + own
static void xor_step(float *v, int m, op_t op) { float t[32]; for (int l = 0; l < 32; ++l) t[l] = op(v[l], v[l ^ m]); memcpy(v, t, sizeof t); }
static void down_step(float *v, int d) { float t[32]; for (int l = 0; l < 32; ++l) { int s = (l + d) < 32 ? l + d : l; t[l] = v[l] + v[s]; } memcpy(v, t, sizeof t); }
static void row_shr_step(float *v, int n) { // DPP row_shr:n, bound_ctrl:1 -> lanes with no source read 0 (extras REDUCE_SUM_DPP_WAVE32 shape)
  float t[32]; for (int l = 0; l < 32; ++l) { int r = l & 15; t[l] = v[l] + (r >= n ? v[l - n] : 0.0f); } memcpy(v, t, sizeof t); }
static uint32_t bits(float f) { uint32_t u; memcpy(&u, &f, 4); return u; }
static float rnd(int dist) {
  double u = (rand() + 1.0) / (RAND_MAX + 2.0), s = (rand() & 1) ? -1 : 1;
  switch (dist) { case 0: return (float)(u * 2 - 1);                       // uniform [-1,1]
                  case 1: return (float)(s * exp((u - 0.5) * 40));          // wide dynamic range
                  case 2: return (float)(s * u * 1e-38);                    // near/below FLT_MIN
                  default: return (float)(1.0 + u * 1e-6) * (float)s; }     // cancellation-heavy
}
int main(void) {
  srand(20261203);
  const int N = 200000; long diffB = 0, diffC = 0, diffD = 0, diffE = 0, lanesB = 0, allsameA = 0;
  for (int it = 0; it < N; ++it) {
    float in[32], A[32], B[32], C[32], D[32], E[32]; int dist = it & 3;
    for (int l = 0; l < 32; ++l) in[l] = rnd(dist);
    memcpy(A, in, sizeof in); memcpy(B, in, sizeof in); memcpy(C, in, sizeof in); memcpy(D, in, sizeof in); memcpy(E, in, sizeof in);
    for (int m = 16; m; m >>= 1) xor_step(A, m, add_own_partner);          // warp_sum (xor 16,8,4,2,1)
    for (int m = 16; m; m >>= 1) xor_step(B, m, add_partner_own);          // permlanex16 / row_xmask|row_ror / quad_perm, DPP operand order
    for (int m = 1; m <= 16; m <<= 1) xor_step(C, m, add_own_partner);     // ascending row_xmask 1,2,4,8 + permlanex16
    for (int d = 16; d; d >>= 1) down_step(D, d);                          // __shfl_down tree, lane 0
    for (int n = 8; n; n >>= 1) row_shr_step(E, n);                        // row_shr 8,4,2,1 -> lanes 15/31, then lane31 += lane15
    float e = E[31] + E[15];
    int same = 1; for (int l = 1; l < 32; ++l) same &= bits(A[l]) == bits(A[0]); allsameA += same;
    for (int l = 0; l < 32; ++l) lanesB += bits(A[l]) != bits(B[l]);
    diffB += bits(A[0]) != bits(B[0]); diffC += bits(A[0]) != bits(C[0]); diffD += bits(A[0]) != bits(D[0]); diffE += bits(A[0]) != bits(e);
  }
  printf("trials %d (4 input distributions round-robin)\n", N);
  printf("warp_sum: all 32 lanes bit-identical in %ld/%d trials\n", allsameA, N);
  printf("descending xor, DPP operand order (partner+own) vs warp_sum: lane0 diffs %ld, any-lane diffs %ld\n", diffB, lanesB);
  printf("shfl_down tree lane0 vs warp_sum lane0: diffs %ld\n", diffD);
  printf("ascending xor (row_xmask 1,2,4,8 then x16) vs warp_sum: diffs %ld (%.2f%%)\n", diffC, 100.0 * diffC / N);
  printf("row_shr 8,4,2,1 + cross-row (extras REDUCE_SUM_DPP_WAVE32 shape) vs warp_sum: diffs %ld (%.2f%%)\n", diffE, 100.0 * diffE / N);
  return 0;
}

// Silicon repro for the ROCm 7.14 24-bit float-path udiv (NOT RUN; box has no GPU).
// Build: hipcc --offload-arch=gfx1030 -O3 repro_div24.hip -o repro_div24 && ./repro_div24
// Expect on ROCm 7.14/10.0: nonzero 'bad' count if the v_rcp_f32 1-ulp error hits (upstream 4fdb108b / 077ec061).
// Expect 0 on a compiler with the upstream fix (22-bit limit) - the masked divide then takes the integer path.
#include <hip/hip_runtime.h>
#include <cstdio>
#include <cstdint>
__global__ void div24(uint32_t X, uint32_t* bad, uint32_t* ex){
  uint32_t y = blockIdx.x * blockDim.x + threadIdx.x;      // numerator 0 .. 2^24-1
  if (y >= (1u<<24)) return;
  uint32_t q = (y & 0xffffffu) / (X & 0xffffffu);          // known-bits 24 -> expandDivRem24 on ROCm 7.14
  uint64_t yy = y, xx = X; uint32_t ref = (uint32_t)(yy / xx);   // 64-bit path, never the float path
  if (q != ref) { if (atomicAdd(bad, 1u) == 0) { ex[0]=X; ex[1]=y; ex[2]=q; ex[3]=ref; } }
}
int main(){
  uint32_t *bad, *ex; hipMalloc(&bad, 4); hipMalloc(&ex, 16);
  uint32_t total = 0; int nx = 0;
  for (uint32_t X = 1; X < (1u<<24); X = X < 4096 ? X + 1 : X * 3 + 1) {  // all small X, then sparse
    hipMemset(bad, 0, 4);
    div24<<<(1u<<24)/256, 256>>>(X, bad, ex);
    uint32_t b = 0, e[4]; hipMemcpy(&b, bad, 4, hipMemcpyDeviceToHost);
    if (b) { hipMemcpy(e, ex, 16, hipMemcpyDeviceToHost); if (nx++ < 10) printf("X=%u bad=%u e.g. %u/%u got %u want %u\n", X, b, e[1], e[0], e[2], e[3]); }
    total += b;
  }
  printf("total bad=%u (divisors with misses: %d)\n", total, nx);
  return 0;
}

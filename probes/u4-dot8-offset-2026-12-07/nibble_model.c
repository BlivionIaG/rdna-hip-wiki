// Host model of v_dot8_u32_u4 / v_dot8_i32_i4 (clamp=0) on Q4_0 x Q8_1 blocks.
// ISA semantics: D = C + sum_{i<8} A.nib[i] * B.nib[i]; u4 zero-extends, i4 sign-extends; wraps mod 2^32.
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <math.h>
static uint32_t udot8(uint32_t a, uint32_t b, uint32_t c){ for(int i=0;i<8;i++) c += ((a>>(4*i))&15)*((b>>(4*i))&15); return c; }
static int32_t sx4(uint32_t n){ n&=15; return n&8 ? (int32_t)n-16 : (int32_t)n; }
static int32_t sdot8(uint32_t a, uint32_t b, int32_t c){ for(int i=0;i<8;i++) c += sx4(a>>(4*i))*sx4(b>>(4*i)); return c; }
static uint32_t w32(const uint8_t*p){ return p[0]|p[1]<<8|p[2]<<16|(uint32_t)p[3]<<24; }
static uint32_t add8_bytes(uint32_t x){ return ((x&0x7F7F7F7Fu)+0x08080808u)^(x&0x80808080u); }
static uint64_t rs=88172645463325252ull; static uint32_t rnd(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return (uint32_t)rs; }

// ref = sum_j (q_j - 8) * y_j, Q4_0 layout: qs[k] low = elem k, high = elem k+16
static int ref(const uint8_t*qs,const int8_t*y){ int s=0; for(int k=0;k<16;k++){ s+=((qs[k]&15)-8)*y[k]; s+=((qs[k]>>4)-8)*y[k+16]; } return s; }
static int m_udot8(const uint8_t*qs,const int8_t*y){ uint32_t sw=0,uh=0,ul=0;
  for(int q=0;q<4;q++){ uint32_t v=w32(qs+4*q), u0=w32((const uint8_t*)y+4*q)^0x80808080u, u1=w32((const uint8_t*)y+16+4*q)^0x80808080u;
    uint32_t yh=((u0>>4)&0x0F0F0F0Fu)|(u1&0xF0F0F0F0u), yl=(u0&0x0F0F0F0Fu)|((u1&0x0F0F0F0Fu)<<4);
    sw=udot8(v,0x11111111u,sw); uh=udot8(v,yh,uh); ul=udot8(v,yl,ul); }
  int sy=0; for(int j=0;j<32;j++) sy+=y[j];
  return (int)((uh<<4)+ul) - (int)(sw<<7) - 8*sy; }          // the -8*sy is ggml's float-side ds.y term, done in int here
static int m_sdot8_exact(const uint8_t*qs,const int8_t*y){ int a=0,b=0,sws=0;
  for(int q=0;q<4;q++){ uint32_t v=w32(qs+4*q)^0x88888888u, u0=w32((const uint8_t*)y+4*q), u1=w32((const uint8_t*)y+16+4*q);
    uint32_t ya=((u0>>4)&0x0F0F0F0Fu)|(u1&0xF0F0F0F0u), yb=((u0&0x0F0F0F0Fu)|((u1&0x0F0F0F0Fu)<<4))^0x88888888u;
    sws=sdot8(v,0x11111111u,sws); a=sdot8(v,ya,a); b=sdot8(v,yb,b); }
  return 16*a+b+8*sws; }
static int m_sdot8_bal(const uint8_t*qs,const int8_t*y){ int a=0,b=0;
  for(int q=0;q<4;q++){ uint32_t v=w32(qs+4*q)^0x88888888u, t0=add8_bytes(w32((const uint8_t*)y+4*q)), t1=add8_bytes(w32((const uint8_t*)y+16+4*q));
    uint32_t ya=((t0>>4)&0x0F0F0F0Fu)|(t1&0xF0F0F0F0u), yb=((t0&0x0F0F0F0Fu)|((t1&0x0F0F0F0Fu)<<4))^0x88888888u;
    a=sdot8(v,ya,a); b=sdot8(v,yb,b); }
  return 16*a+b; }
static int m_sdot8_naive(const uint8_t*qs,const int8_t*y){ // raw Q4_0 nibbles read as i4 (no ^8), exact y split
  int a=0,b=0,sws=0;
  for(int q=0;q<4;q++){ uint32_t v=w32(qs+4*q), u0=w32((const uint8_t*)y+4*q), u1=w32((const uint8_t*)y+16+4*q);
    uint32_t ya=((u0>>4)&0x0F0F0F0Fu)|(u1&0xF0F0F0F0u), yb=((u0&0x0F0F0F0Fu)|((u1&0x0F0F0F0Fu)<<4))^0x88888888u;
    sws=sdot8(v,0x11111111u,sws); a=sdot8(v,ya,a); b=sdot8(v,yb,b); }
  int sy=0; for(int j=0;j<32;j++) sy+=y[j];
  return 16*a+b+8*sws - 8*sy; }   // treats nibble as q (then subtracts 8*sy) -- wrong for q>=8

int main(void){
  // 1) exhaustive single element: put (w,y) in element 0, everything else q=8 (zero), y=0
  long bad[4]={0}; int maxbad_y_bal=-999;
  for(int w=0;w<16;w++) for(int yy=-128;yy<=127;yy++){
    uint8_t qs[16]; int8_t y[32]={0}; for(int k=0;k<16;k++) qs[k]=0x88; qs[0]=(uint8_t)(0x80|w); y[0]=(int8_t)yy;
    int r=ref(qs,y);
    if(m_udot8(qs,y)!=r) bad[0]++; if(m_sdot8_exact(qs,y)!=r) bad[1]++;
    if(m_sdot8_bal(qs,y)!=r){ bad[2]++; } else if (w!=8 && yy>maxbad_y_bal) maxbad_y_bal=yy;
    if(m_sdot8_naive(qs,y)!=r) bad[3]++; }
  printf("exhaustive 16x256 (w,y) pairs: mismatches udot8=%ld sdot8_exact=%ld sdot8_balanced=%ld sdot8_naive_raw_nibble=%ld\n",bad[0],bad[1],bad[2],bad[3]);
  // which y break balanced?
  int lo=999,hi=-999; for(int yy=-128;yy<=127;yy++){ uint8_t qs[16]; int8_t y[32]={0}; for(int k=0;k<16;k++) qs[k]=0x88; qs[0]=0x8F; y[0]=(int8_t)yy;
    if(m_sdot8_bal(qs,y)!=ref(qs,y)){ if(yy<lo)lo=yy; if(yy>hi)hi=yy; } }
  printf("balanced digits fail for y in [%d,%d] (exactly the y>119 range)\n",lo,hi);
  // 2) worst-case accumulator bounds (udot8 planes)
  { uint8_t qs[16]; int8_t y[32]; for(int k=0;k<16;k++) qs[k]=0xFF; for(int j=0;j<32;j++) y[j]=127;
    uint32_t sw=0,uh=0,ul=0; for(int q=0;q<4;q++){ uint32_t v=w32(qs+4*q),u0=w32((uint8_t*)y+4*q)^0x80808080u,u1=w32((uint8_t*)y+16+4*q)^0x80808080u;
      uint32_t yh=((u0>>4)&0x0F0F0F0Fu)|(u1&0xF0F0F0F0u), yl=(u0&0x0F0F0F0Fu)|((u1&0x0F0F0F0Fu)<<4);
      sw=udot8(v,0x11111111u,sw); uh=udot8(v,yh,uh); ul=udot8(v,yl,ul);} 
    printf("worst block: sw=%u (sw<<7=%u) uh=%u ul=%u (uh<<4)+ul=%u  (all << 2^31)\n",sw,sw<<7,uh,ul,(uh<<4)+ul); }
  // 3) random blocks, Q8_1-style quantization y = round(x/d), d = amax/127
  long n=200000, badr[4]={0}, blocks_gt119=0; double relerr_bal=0; int cnt_bal=0;
  for(long t=0;t<n;t++){ uint8_t qs[16]; int8_t y[32]; float x[32]; float amax=0;
    for(int k=0;k<16;k++) qs[k]=(uint8_t)rnd();
    for(int j=0;j<32;j++){ float u=((rnd()>>8)/16777216.f)*2-1, v=((rnd()>>8)/16777216.f)*2-1; x[j]=u+v; if(fabsf(x[j])>amax) amax=fabsf(x[j]); }
    float d=amax/127.f; int gt=0; for(int j=0;j<32;j++){ int q=(int)lrintf(x[j]/d); y[j]=(int8_t)q; if(q>119) gt=1; }
    blocks_gt119+=gt; int r=ref(qs,y);
    badr[0]+=m_udot8(qs,y)!=r; badr[1]+=m_sdot8_exact(qs,y)!=r; badr[3]+=m_sdot8_naive(qs,y)!=r;
    // rejected scheme: requantize to [-119,119] (d'=amax/119) then balanced sdot8 -- compare in float to the 127 path
    float d2=amax/119.f; int8_t y2[32]; for(int j=0;j<32;j++) y2[j]=(int8_t)lrintf(x[j]/d2);
    int rb=m_sdot8_bal(qs,y2); badr[2]+= (rb!=ref(qs,y2));
    double exact=0; for(int k=0;k<16;k++){ exact+=((qs[k]&15)-8)*(double)x[k]; exact+=((qs[k]>>4)-8)*(double)x[k+16]; }
    if(fabs(exact)>1){ relerr_bal+=fabs(rb*d2-exact)/fabs(exact) - fabs(r*d-exact)/fabs(exact); cnt_bal++; } }
  printf("random %ld blocks: integer mismatches udot8=%ld sdot8_exact=%ld sdot8_balanced(on [-119,119] input)=%ld sdot8_naive=%ld\n",n,badr[0],badr[1],badr[2],badr[3]);
  printf("Q8_1 blocks (d=amax/127) with some y>119: %.1f%%  -> balanced sdot8 needs a requant to d=amax/119\n",100.0*blocks_gt119/n);
  printf("mean extra |rel err| of the 119-requant vs the 127 path (per block dot, |exact|>1): %+.4f%%\n",100*relerr_bal/cnt_bal);
  return 0; }

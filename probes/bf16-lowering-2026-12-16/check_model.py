# Host model: does "f32 fma, then f32->bf16 RNE" (what ROCm 7.14 __hfma and hipcc 5.7.1 __hfma both emit on
# gfx1030/gfx1100: v_fmac_f32 + bfe/add3 RNE) equal a correctly rounded bf16 fma? Also checks that the
# RNE sequence is redundant after v_max_f32 (bf16 inputs -> result already bf16-exact), and truncation (clang 17).
import struct, random
from fractions import Fraction as F
def f32(x): return struct.unpack('<f',struct.pack('<f',x))[0]
def bits(x): return struct.unpack('<I',struct.pack('<f',x))[0]
def frombits(u): return struct.unpack('<f',struct.pack('<I',u&0xffffffff))[0]
def bf(u16): return frombits(u16<<16)
def rne_bf16_bits(x):            # the emitted sequence: u + 0x7fff + ((u>>16)&1), NaN -> |0x400000
    u=bits(x)
    if x!=x: return (u|0x400000)>>16
    return ((u+0x7fff+((u>>16)&1))&0xffffffff)>>16
def rn_exact_to_bf16(q):          # correctly rounded F -> bf16 (finite, normal range only)
    if q==0: return 0
    s=0 if q>0 else 1; a=abs(q); e=0
    while a>=2: a/=2; e+=1
    while a<1: a*=2; e-=1
    m=a*128; fl=int(m); r=m-fl
    if r>F(1,2) or (r==F(1,2) and fl%2): fl+=1
    if fl==256: fl=128; e+=1
    return (s<<15)|((e+127)<<7)|(fl-128)
def rn_exact_to_f32(q):
    if q==0: return 0.0
    s=-1 if q<0 else 1; a=abs(q); e=0
    while a>=2: a/=2; e+=1
    while a<1: a*=2; e-=1
    m=a*(1<<23); fl=int(m); r=m-fl
    if r>F(1,2) or (r==F(1,2) and fl%2): fl+=1
    return s*float(F(fl,1<<23)*F(2)**e)
random.seed(20261216)
N=200000; bad=0; ex=None
for _ in range(N):
    ea=random.randint(120,134); eb=random.randint(120,134)
    a=(random.getrandbits(1)<<15)|(ea<<7)|random.getrandbits(7)
    b=(random.getrandbits(1)<<15)|(eb<<7)|random.getrandbits(7)
    # c close to -a*b or far below it: where the f32 rounding of the sum can land on a bf16 tie
    ec=ea+eb-127-random.randint(8,24)
    if not 1<=ec<=254: continue
    c=(random.getrandbits(1)<<15)|(ec<<7)|random.getrandbits(7)
    A,B,C=F(bf(a)),F(bf(b)),F(bf(c))
    exact=A*B+C
    hw=rne_bf16_bits(rn_exact_to_f32(exact))   # f32 fma (single rounding to f32), then RNE to bf16
    ok=rn_exact_to_bf16(exact)
    if hw!=ok:
        bad+=1
        if ex is None: ex=(a,b,c,hw,ok)
print(f"fma double rounding: {bad} / {N} random bf16 triples differ from correctly rounded bf16 fma (|c| 2^-8..2^-24 of |a*b|)")
if ex: a,b,c,hw,ok=ex; print(f"  example a=0x{a:04x} b=0x{b:04x} c=0x{c:04x}: f32-fma+RNE=0x{hw:04x}, exact-RNE=0x{ok:04x}")
# product exactness: bf16*bf16 fits in f32 (8b x 8b = 16b significand <= 24b)
pe=sum(1 for _ in range(100000) if (lambda a,b: F(f32(bf(a)*bf(b)))==F(bf(a))*F(bf(b)))(random.randint(0x3c00,0x43ff),random.randint(0x3c00,0x43ff)))
print(f"bf16*bf16 product exact in f32: {pe} / 100000")
# max: RNE after v_max_f32 of two bf16 values is an identity on non-NaN inputs
idm=sum(1 for _ in range(100000) if (lambda a,b: rne_bf16_bits(max(bf(a),bf(b)))==(bits(max(bf(a),bf(b)))>>16))(random.randint(0,0x7f7f),random.randint(0,0x7f7f)))
print(f"RNE(v_max_f32(bf16,bf16)) == plain >>16: {idm} / 100000 (sequence is redundant except NaN quieting)")
# clang 17 truncation vs RNE on a+b
tr=0
for _ in range(100000):
    a=random.randint(0x3c00,0x43ff); b=random.randint(0x3c00,0x43ff); s=f32(bf(a)+bf(b))
    tr+= (bits(s)>>16)!=rne_bf16_bits(s)
print(f"clang 17 native __bf16 add (store_short_d16_hi = truncate) != RNE: {tr} / 100000")

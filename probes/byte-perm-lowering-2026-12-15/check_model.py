# Host model of v_perm_b32 (RDNA2 ISA 70648 sec. VOP3 op 836) + exactness checks of the probe helpers.
import random, struct
M=0xffffffff
def perm(s0,s1,sel):
    inb=[(s1>>(8*i))&0xff for i in range(4)]+[(s0>>(8*i))&0xff for i in range(4)]
    out=0
    for k in range(4):
        b=(sel>>(8*k))&0xff
        if b>=13: v=0xff
        elif b==12: v=0
        elif b in (8,9,10,11): v=0xff if inb[{8:1,9:3,10:5,11:7}[b]]&0x80 else 0
        else: v=inb[b]
        out|=v<<(8*k)
    return out
def bp_cuda(x,y,s):  # CUDA / HIP-old semantics: nibble k (bits 2:0) indexes {x bytes 0-3, y bytes 4-7}
    c=[(x>>(8*i))&0xff for i in range(4)]+[(y>>(8*i))&0xff for i in range(4)]
    return sum(c[(s>>(4*k))&7]<<(8*k) for k in range(4))
def bp_new(x,y,s):
    sel=perm(0,s,0x04010400); sel=((sel|(sel<<4))&M)&0x07070707; return perm(y,x,sel)
random.seed(1); bad=0
for _ in range(200000):
    x,y,s=(random.getrandbits(32) for _ in range(3))
    if bp_new(x,y,s)!=bp_cuda(x,y,s): bad+=1
print("byte_perm_new vs CUDA semantics, 200k random (x,y,s): mismatches =",bad)
print("interleave 0x5140 == perm(b,a,0x05010400):", all(bp_cuda(a,b,0x5140)==perm(b,a,0x05010400) for a,b in ((random.getrandbits(32),random.getrandbits(32)) for _ in range(10000))))
CB=[0x03020100,0x0a080604,0xfdfeff00,0xf6f8fafc]
tab=[(CB[i//4]>>(8*(i%4)))&0xff for i in range(16)]
def lut16(n):
    s=n&0x07070707; r0=perm(CB[1],CB[0],s); r1=perm(CB[3],CB[2],s)
    m=(((n>>3)&0x01010101)*0xff)&M; return (r0&~m&M)|(r1&m)
def lut16_p3(n):
    s=n&0x07070707; r0=perm(CB[1],CB[0],s); r1=perm(CB[3],CB[2],s)
    return perm(r1,r0,((n>>1)&0x04040404)|0x03020100)
ok1=ok2=True
for v in range(1<<16):
    n=sum(((v>>(4*k))&15)<<(8*k) for k in range(4)); ref=sum(tab[(v>>(4*k))&15]<<(8*k) for k in range(4))
    ok1&=lut16(n)==ref; ok2&=lut16_p3(n)==ref
print("lut16 (bfi+mul mask) exact over all 65536 nibble quads:",ok1)
print("lut16_p3 (3x v_perm) exact over all 65536 nibble quads:",ok2)
def f16(u): return struct.unpack('<e',struct.pack('<H',u))[0]
okm=True
for b in range(256):
    x=b^0x80; lo=perm(0x64646464,x,0x04010400)&0xffff
    okm&= f16(lo)-1152.0 == (b-256 if b>127 else b)
print("int8 -> f16 via perm(0x64646464,x^0x80,..) - 1152 exact for all 256 bytes:",okm)

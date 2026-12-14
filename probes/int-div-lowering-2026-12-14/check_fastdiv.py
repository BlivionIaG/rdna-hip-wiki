import random
def init(d):
    L=0
    while L<32 and (1<<L)<d: L+=1
    mp=((1<<32)*((1<<L)-d))//d+1
    return mp & 0xffffffff, L
def fd(n,mp,L,d):
    q=(((n*mp)>>32)+n)&0xffffffff  # 32-bit add wraps
    return q>>L
bad={}
for d in list(range(1,5000))+[65535,65536,1<<20,(1<<31)-1,1<<31]:
    mp,L=init(d)
    ns=[0,1,d-1,d,d+1,(1<<31)-1,(1<<31),(1<<32)-1]+[random.getrandbits(31) for _ in range(200)]+[random.getrandbits(32) for _ in range(50)]
    for n in ns:
        if n<0: continue
        if fd(n,mp,L,d)!=n//d:
            bad.setdefault('n<2^31' if n<(1<<31) else 'n>=2^31',[]).append((d,n))
print({k:(len(v),v[:3]) for k,v in bad.items()})
import struct
def f32(x): return struct.unpack('f',struct.pack('f',x))[0]
fb=0
for d in [3,7,80,96,100,127,128,1000,4095]:
    rd=f32(1.0/d)
    for n in [random.randrange(0,1<<24) for _ in range(20000)]:
        if int(f32(f32(float(n))*rd))!=n//d: fb+=1; ex=(d,n); break
print('ftrick fails (d with any miss, n<2^24):',fb, ex if fb else '')

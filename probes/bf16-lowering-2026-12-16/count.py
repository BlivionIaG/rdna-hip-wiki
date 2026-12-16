# Per-kernel counters for the bf16 probe: metadata + whole-kernel and hot-loop instruction classes.
import re,sys
s=open(sys.argv[1]).read()
meta={}
for m in re.finditer(r'\.amdhsa_kernel (\S+)\n(.*?)\.end_amdhsa_kernel', s, re.S):
    b=m.group(2); g=lambda k: (re.search(r'\.amdhsa_'+k+r'\s+(\d+)', b) or [None,'?'])[1]
    meta[m.group(1)]=(g('next_free_vgpr'),g('next_free_sgpr'),g('group_segment_fixed_size'),g('private_segment_fixed_size'))
C=[('valu',r'v_'),('fma32',r'v_fma(c|k|mk)?_f32|v_mac_f32'),('f16',r'v_(fmac|fma|add|mul)_f16'),('pk16',r'v_pk_'),('mix',r'v_fma_mix'),
   ('dot2',r'v_dot2'),('unpk',r'v_lshlrev_b32_e32 v\d+, 16|v_and_b32_e32 v\d+, 0xffff0000'),('rne',r'v_add3_u32|v_bfe_u32 v\d+, v\d+, 16, 1'),
   ('cmpu',r'v_cmp_u_f32|v_cmp_o_f32'),('cndm',r'v_cndmask'),('perm',r'v_perm_b32|v_and_or_b32|v_lshl_or_b32')]
def ins(body): return [l.strip() for l in body.split('\n') if l.strip() and not l.strip().startswith(('.',';')) and not l.strip().endswith(':')]
def loop(body):
    # innermost back-edge: label L ... s_cbranch_* L
    best=None
    for m in re.finditer(r'^(\.LBB\w+):', body, re.M):
        lab=m.group(1); j=body.find('s_cbranch', m.end())
        mm=re.search(r's_cbranch_\w+ '+re.escape(lab)+r'\b', body[m.end():])
        if mm:
            seg=body[m.end():m.end()+mm.end()]
            if best is None or len(seg)<len(best): best=seg
    return best
print(f"{'kernel':20s} vgpr sgpr lds priv occ | all valu " + " ".join(f"{n:>5s}" for n,_ in C[1:]) + " | loop: n valu " + " ".join(f"{n:>5s}" for n,_ in C[1:]))
for fn in re.finditer(r'^(k_\w+):[ \t]*(;[^\n]*)?\n(.*?)^\s*\.Lfunc_end', s, re.S|re.M):
    name=fn.group(1); body=fn.group(3); I=ins(body)
    vg,sg,lds,pr=meta.get(name,('?',)*4)
    try: occ=min(16,1024//(((int(vg)+15)//16)*16))  # wave32, VGPR granule 16 ([vgpr-occupancy.md])
    except: occ='?'
    cnt=lambda L,p: sum(1 for l in L if re.match(p,l))
    row=f"{name:20s} {vg:>4} {sg:>4} {lds:>3} {pr:>4} {occ:>3} | {len(I):3d} {cnt(I,C[0][1]):4d} "+" ".join(f"{cnt(I,p):5d}" for _,p in C[1:])
    lp=loop(body)
    if lp:
        L=ins(lp); row+=f" | {len(L):5d} {cnt(L,C[0][1]):4d} "+" ".join(f"{cnt(L,p):5d}" for _,p in C[1:])
    print(row)
print("occ = min(16, 1024/ceil16(vgpr)) waves/SIMD32 from VGPR only (LDS 0 everywhere). unpk = bf16->f32 shift/mask; rne = f32->bf16 RNE (bfe+add3); perm = repack.")

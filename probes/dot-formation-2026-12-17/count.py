# Per-kernel counters for the dot-formation probe (2026-12-17).
# occ = min(16, 1024/ceil16(vgpr)) waves per SIMD32, wave32, VGPR term only (LDS 0, SGPR never binds on gfx10).
import re,sys
s=open(sys.argv[1]).read()
meta={}
for m in re.finditer(r'\.amdhsa_kernel (\S+)\n(.*?)\.end_amdhsa_kernel', s, re.S):
    b=m.group(2); g=lambda k: (re.search(r'\.amdhsa_'+k+r'\s+(\d+)', b) or [None,'?'])[1]
    meta[m.group(1)]=(g('next_free_vgpr'),g('next_free_sgpr'),g('group_segment_fixed_size'),g('private_segment_fixed_size'))
C=[('dot',r'v_dot'),('mix',r'v_fma_mix|v_mad_mix'),('mul',r'v_mul_(i32_i24|u32_u24|lo_u32|f32)|v_mad_u32_u24|v_mad_i32_i24'),
   ('perm',r'v_perm_b32|v_lshl_or_b32|v_and_or_b32|v_or_b32|v_lshlrev_b32|v_lshrrev_b(16|32)|v_bfe_|v_and_b32|v_ashrrev'),('add',r'v_add(3)?_(nc_u32|u32|f32)'),('salu_bits',r's_(lshl|lshr|ashr|bfe|sext|and)_')]
def ins(body): return [l.strip() for l in body.split('\n') if l.strip() and not l.strip().startswith(('.',';')) and not l.strip().endswith(':')]
def loop(body):
    best=None
    for m in re.finditer(r'^(\.LBB\w+):', body, re.M):
        lab=m.group(1); mm=re.search(r's_cbranch_\w+ '+re.escape(lab)+r'\b', body[m.end():])
        if mm:
            seg=body[m.end():m.end()+mm.end()]
            if best is None or len(seg)<len(best): best=seg
    return best
hdr=f"{'kernel':24s} vgpr sgpr lds occ | all valu "+" ".join(f"{n:>5s}" for n,_ in C)+" | loop: n valu "+" ".join(f"{n:>5s}" for n,_ in C)+" w/it valu/w"
print(hdr)
for fn in re.finditer(r'^(k_\w+):[ \t]*(;[^\n]*)?\n(.*?)^\s*\.Lfunc_end', s, re.S|re.M):
    name=fn.group(1); body=fn.group(3); I=ins(body)
    vg,sg,lds,pr=meta.get(name,('?',)*4)
    try: occ=min(16,1024//(((int(vg)+15)//16)*16))
    except: occ='?'
    cnt=lambda L,p: sum(1 for l in L if re.match(p,l))
    row=f"{name:24s} {vg:>4} {sg:>4} {lds:>3} {occ:>3} | {len(I):3d} {cnt(I,r'v_'):4d} "+" ".join(f"{cnt(I,p):5d}" for _,p in C)
    lp=loop(body)
    if lp:
        L=ins(lp); row+=f" | {len(L):5d} {cnt(L,r'v_'):4d} "+" ".join(f"{cnt(L,p):5d}" for _,p in C)
        inc=re.search(r's_add_i32 s\d+, s\d+, (\d+)',lp); cmp=re.search(r's_cmp_(?:eq|lg)_u32 s\d+, (0x[0-9a-f]+|\d+)',lp)
        if inc and cmp:
            trips=int(cmp.group(1),0)//int(inc.group(1)); w=64//trips
            row+=f" {w:4d} {cnt(L,r'v_')/w:5.2f}"
    print(row)
print("w/it = packed 32-bit words (4xi8 or 2xf16) consumed per loop iteration (NK=64 words); valu/w = loop VALU per word. perm = byte/bit shuffle VALU.")

import re,sys
s=open(sys.argv[1]).read()
pats=[('cvt_f16_f32',r'v_cvt_f16_f32'),('pkrtz',r'v_cvt_pkrtz'),('pack_b32',r'v_pack_b32_f16'),('sdwa',r'.*(dst_sel|src0_sel|src1_sel)'),('med3',r'v_med3'),('max_f32',r'v_max_f32'),('min_f32',r'v_min_f32'),('rndne',r'v_rndne'),('cvt_i32',r'v_cvt_i32_f32'),('perm',r'v_perm_b32'),('lshl_or',r'v_lshl_or|v_or3|v_lshlrev|v_and_or'),('and',r'v_and_b32'),('bfe',r'v_bfe'),('cndmask',r'v_cndmask'),('vmem_ld',r'global_load'),('vmem_st',r'global_store')]
print(f"{'kernel':16s} VGPR SGPR Occ insts "+" ".join(p[0] for p in pats))
for m in re.finditer(r'^(\S+):\s*; @(\S+)\n(.*?)\.Lfunc_end',s,re.S|re.M):
    name=m.group(1); body=m.group(3); tail=s[m.end():m.end()+8000]
    g=lambda k: (re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    ins=[l.strip() for l in body.split('\n') if re.match(r'\s+[a-z_]',l) and not re.match(r'\s+\.',l)]
    c=lambda p: len([l for l in ins if re.match(p,l)])
    print(f"{name:16s} {g('NumVgprs'):4s} {(g('NumSgprs') if g('NumSgprs')!='?' else g('TotalNumSgprs')):4s} {g('Occupancy'):3s} {len(ins):5d} "+" ".join(f"{c(p[1]):{len(p[0])}d}" for p in pats))

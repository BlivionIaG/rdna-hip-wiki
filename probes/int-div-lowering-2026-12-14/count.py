import re,sys
s=open(sys.argv[1]).read()
meta={}
for m in re.finditer(r'\.name:\s+(\S+)\n(.*?)(?=\n  - \.|\n\.end_amdgpu_metadata)', s, re.S):
    b=m.group(2)
    g=lambda k: (re.search(r'\.'+k+r':\s+(\d+)', b) or [None,'?'])[1]
    meta[m.group(1)]=(g('sgpr_count'),g('vgpr_count'),g('group_segment_fixed_size'))
for fn in re.finditer(r'^([A-Za-z_]\w*):[ \t]*(;[^\n]*)?\n(.*?)^\s*\.Lfunc_end', s, re.S|re.M):
    name=fn.group(1); body=fn.group(3)
    ins=[l.strip() for l in body.split('\n') if l.strip() and not l.strip().startswith(('.',';')) and not l.strip().endswith(':')]
    c=lambda p: sum(1 for l in ins if re.match(p,l))
    sg,vg,lds=meta.get(name,('?','?','?'))
    mv=re.search(r'\.set \.L'+re.escape(name)+r'\.num_vgpr, (\d+)', s)
    if vg=='?' and mv: vg=mv.group(1)
    try: occ=min(16, 1024//(((int(vg)+15)//16)*16))
    except: occ='?'
    print(f"{name[:34]:34s} vgpr={vg:>3} sgpr={sg:>3} occ={occ} insts={len(ins):3d} v={c(r'v_'):3d} s={c(r's_(?!waitcnt|load|endpgm|nop)'):3d} rcp_iflag={c(r'v_rcp_iflag')} rcp={c(r'v_rcp_f32')} mul_hi={c(r'(v|s)_mul_hi')} cvt={c(r'v_cvt')} cmp={c(r'(v|s)_cmp')} cndmask={c(r'v_cndmask')} branch={c(r's_cbranch')}")

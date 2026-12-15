import re,sys
s=open(sys.argv[1]).read()
meta={}
for m in re.finditer(r'\.amdhsa_kernel (\S+)\n(.*?)\.end_amdhsa_kernel', s, re.S):
    b=m.group(2); g=lambda k: (re.search(r'\.amdhsa_'+k+r'\s+(\d+)', b) or [None,'?'])[1]
    meta[m.group(1)]=(g('next_free_sgpr'),g('next_free_vgpr'),g('group_segment_fixed_size'),g('private_segment_fixed_size'))
print(f"{'kernel':20s} vgpr sgpr*  lds_B priv vgpr_occ insts valu salu perm bfi ds_rd ds_wr scr cvt_ub sdwa")
for fn in re.finditer(r'^(k_\w+):[ \t]*(;[^\n]*)?\n(.*?)^\s*\.Lfunc_end', s, re.S|re.M):
    name=fn.group(1); body=fn.group(3)
    ins=[l.strip() for l in body.split('\n') if l.strip() and not l.strip().startswith(('.',';')) and not l.strip().endswith(':')]
    c=lambda p: sum(1 for l in ins if re.match(p,l))
    sg,vg,lds,pr=meta.get(name,('?','?','?','?'))
    try: occ=min(16, 1024//(((int(vg)+15)//16)*16))
    except: occ='?'
    print(f"{name:20s} {vg:>4} {sg:>5} {lds:>6} {pr:>4} {occ:>8} {len(ins):5d} {c(r'v_'):4d} {c(r's_(?!waitcnt|load|endpgm|nop|barrier)'):4d} {c(r'v_perm_b32'):4d} {c(r'v_bfi'):3d} {c(r'ds_read|ds_load'):5d} {c(r'ds_write|ds_store'):5d} {c(r'(buffer|scratch)_(load|store)'):3d} {c(r'v_cvt_f32_ubyte'):6d} {sum(1 for l in ins if 'src0_sel' in l or 'dst_sel' in l):4d}")
print("* sgpr = .amdhsa_next_free_sgpr (excl. VCC/flat-scratch extras); vgpr_occ = min(16, 1024/ceil16(vgpr)) wave32, LDS not included")

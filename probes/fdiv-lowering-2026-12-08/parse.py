import re,sys
s=open(sys.argv[1]).read()
print(f"{'kernel':16s} VGPR SGPR LDS scr Occ insts div_scale div_fmas div_fixup rcp rsq sqrt denorm_mode frexp ldexp cmp_class v_mul v_fma")
for m in re.finditer(r'^(\S+):\s*; @(\S+)\n(.*?)\.Lfunc_end',s,re.S|re.M):
    name=m.group(1); body=m.group(3); tail=s[m.end():m.end()+8000]
    g=lambda k: (re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    ins=[l.strip() for l in body.split('\n') if re.match(r'\s+[a-z_]',l) and not re.match(r'\s+\.',l)]
    c=lambda p: len([l for l in ins if re.match(p,l)])
    print(f"{name:16s} {g('NumVgprs'):4s} {(g('NumSgprs') if g('NumSgprs')!='?' else g('TotalNumSgprs')):4s} {g('LDSByteSize'):3s} {g('ScratchSize'):3s} {g('Occupancy'):3s} {len(ins):5d} {c(r'v_div_scale'):9d} {c(r'v_div_fmas'):8d} {c(r'v_div_fixup'):9d} {c(r'v_rcp'):3d} {c(r'v_rsq'):3d} {c(r'v_sqrt'):4d} {c(r's_denorm_mode'):11d} {c(r'v_frexp'):5d} {c(r'v_ldexp'):5d} {c(r'v_cmp_class'):9d} {c(r'v_mul_f32'):5d} {c(r'v_fma'):5d}")

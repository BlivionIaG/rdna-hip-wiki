import re,sys
s=open(sys.argv[1]).read()
print(f"{'kernel':22s} VGPR SGPR LDS scr Occ insts v_exp v_log ldexp cndmask cmp v_mul v_fma(k/mac) v_add/sub v_rcp")
for m in re.finditer(r'^(\S+):\s*; @(\S+)\n(.*?)\.Lfunc_end',s,re.S|re.M):
    name=m.group(1); body=m.group(3); tail=s[m.end():m.end()+8000]
    g=lambda k: (re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    ins=[l.strip() for l in body.split('\n') if re.match(r'\s+[a-z_]',l) and not re.match(r'\s+\.',l)]
    c=lambda p: len([l for l in ins if re.match(p,l)])
    sg=g('NumSgprs') if g('NumSgprs')!='?' else g('TotalNumSgprs')
    print(f"{name:22s} {g('NumVgprs'):4s} {sg:4s} {g('LDSByteSize'):3s} {g('ScratchSize'):3s} {g('Occupancy'):3s} {len(ins):5d} {c(r'v_exp_f32'):5d} {c(r'v_log_f32'):5d} {c(r'v_ldexp'):5d} {c(r'v_cndmask'):7d} {c(r'v_cmp'):3d} {c(r'v_mul_f32'):5d} {c(r'v_fma|v_mac|v_fmac|v_fmaak|v_fmamk'):12d} {c(r'v_(add|sub|subrev)_f32'):9d} {c(r'v_rcp'):5d}")

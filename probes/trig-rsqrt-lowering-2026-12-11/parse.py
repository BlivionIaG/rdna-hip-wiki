import re,sys
s=open(sys.argv[1]).read()
print(f"{'kernel':20s} VGPR SGPR scr Occ insts v_sin v_cos fract cndmask cmp mul fma/mad mbcnt_hi ldexp v_rsq v_sqrt v_exp v_log branch")
for m in re.finditer(r'^(\w+):\s*(?:;[^\n]*)?\n(.*?)\.Lfunc_end\d+',s,re.S|re.M):
    name=m.group(1); body=m.group(2); tail=s[m.end():m.end()+6000]
    if name.startswith('.'): continue
    g=lambda k:(re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    ins=[l.strip() for l in body.split('\n') if re.match(r'\s+[a-z_]',l) and not re.match(r'\s+\.',l)]
    c=lambda p: len([l for l in ins if re.match(p,l)])
    print(f"{name:20s} {g('NumVgprs'):4s} {g('NumSgprs'):4s} {g('ScratchSize'):3s} {g('Occupancy'):3s} {len(ins):5d} {c('v_sin'):5d} {c('v_cos'):5d} {c('v_fract'):5d} {c('v_cndmask'):7d} {c('v_cmp'):3d} {c('v_mul_'):3d} {c(r'v_(fma|mad|mac|fmac|fmaak|fmamk)'):7d} {c('v_mul_hi|v_mad_u64|v_mad_u32'):8d} {c('v_ldexp'):5d} {c('v_rsq'):5d} {c('v_sqrt'):6d} {c('v_exp'):5d} {c('v_log'):5d} {c(r's_cbranch'):6d}")

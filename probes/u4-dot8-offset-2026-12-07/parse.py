import re,subprocess,sys
s=open(sys.argv[1] if len(sys.argv)>1 else 'dot8_probe-hip-amdgcn-amd-amdhsa-gfx1030.s').read()
for m in re.finditer(r'^(\S+):\s*; @(\S+)\n(.*?)\.Lfunc_end',s,re.S|re.M):
    name=m.group(1); body=m.group(3)
    dem=subprocess.run(['c++filt',name],capture_output=True,text=True).stdout.strip()
    tail=s[m.end():m.end()+8000]
    g=lambda k: (re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    ins=[l for l in body.split('\n') if l.startswith('\t') and not l.startswith('\t.') and not l.startswith('\t;')]
    c=lambda p: len([l for l in ins if re.search(p,l)])
    loads=[l for l in ins if re.match(r'\t(global|buffer)_load',l)]
    print(f"{dem[:44]:44s} VGPR={g('NumVgprs')} SGPR={(g('NumSgprs') if g('NumSgprs')!='?' else g('TotalNumSgprs'))} LDS={g('LDSByteSize')} scratch={g('ScratchSize')} Occ={g('Occupancy')} insts={len(ins)} udot8={c(r'v_dot8_u32_u4')} sdot8={c(r'v_dot8_i32_i4')} dot4={c(r'v_dot4c?_i32_i8')} vmem_loads={len(loads)} slc_loads={len([l for l in loads if ' slc' in l])} waitcnt={c(r's_waitcnt')}")

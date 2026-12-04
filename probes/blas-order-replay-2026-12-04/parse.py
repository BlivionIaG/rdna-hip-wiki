import re,subprocess,sys
s=open(sys.argv[1] if len(sys.argv)>1 else 'mix_probe-hip-amdgcn-amd-amdhsa-gfx1030.s').read()
for m in re.finditer(r'^(\S+):\s*; @(\S+)\n(.*?)\.Lfunc_end',s,re.S|re.M):
    name=m.group(1); body=m.group(3)
    dem=subprocess.run(['c++filt',name],capture_output=True,text=True).stdout.strip()
    tail=s[m.end():m.end()+3000]
    g=lambda k: (re.search(r'; '+k+r'[:=] ?(\S+)',tail) or [None,'?'])[1]
    nins=len([l for l in body.split('\n') if l.startswith('\t') and not l.startswith('\t.') and not l.startswith('\t;')])
    ds=len(re.findall(r'\tds_',body)); bperm=len(re.findall(r'ds_bpermute|ds_swizzle',body))
    adds=len(re.findall(r'\tv_add_f32',body)); fma=len(re.findall(r'\tv_(fma|fmac|mac|mad)_f32',body))
    print(f"{dem[:60]:60s} VGPR={g('NumVgprs')} SGPR={g('NumSgprs')} LDS={g('LDSByteSize')} scratch={g('ScratchSize')} Occ={g('Occupancy')} insts={nins} ds={ds} bperm/swz={bperm} v_add_f32={adds} fma/mac={fma}")

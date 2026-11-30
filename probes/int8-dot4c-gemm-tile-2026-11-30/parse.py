import re,sys,subprocess
s=open(sys.argv[1]).read()
meta=s[s.find('amdhsa.kernels'):]
for blk in re.split(r'\n  - ', meta)[1:]:
    def g(k):
        m=re.search(r'\.'+k+r':\s+(\S+)',blk); return m.group(1) if m else '-'
    name=g('name')
    if 'sdot4' not in name and 'splitk' not in name: continue
    dn=subprocess.run(['c++filt'],input=name,capture_output=True,text=True).stdout.strip()
    print(f"vgpr={g('vgpr_count')} sgpr={g('sgpr_count')} lds={g('group_segment_fixed_size')} priv={g('private_segment_fixed_size')} vspill={g('vgpr_spill_count')} sspill={g('sgpr_spill_count')} wg={g('max_flat_workgroup_size')} wave={g('wavefront_size')} :: {dn}")

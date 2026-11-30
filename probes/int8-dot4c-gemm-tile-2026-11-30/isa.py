import re,sys,subprocess,collections
s=open(sys.argv[1]).read().split('\n')
cur=None; stats={}
for l in s:
    m=re.match(r'^(_Z\S+):',l)
    if m: cur=m.group(1); stats[cur]=collections.Counter(); continue
    if cur and l.strip().startswith('.Lfunc_end'): cur=None; continue
    if cur:
        t=l.strip().split()
        if t and not t[0].startswith(('.',';')) and not t[0].endswith(':'): stats[cur][t[0]]+=1
keys=['v_dot4c_i32_i8_e32','v_dot4_i32_i8','ds_read_b128','ds_write_b32','ds_write2_b32','ds_write2st64_b32','global_load_dwordx4','s_barrier','buffer_gl0_inv','buffer_gl1_inv','v_cvt_f32_i32','v_mul_f32_e32','v_fma_f32','v_fmac_f32_e32','s_waitcnt','s_waitcnt_vscnt']
want=sys.argv[2:]
for k,c in stats.items():
    dn=subprocess.run(['c++filt'],input=k,capture_output=True,text=True).stdout.strip()
    if any(w in dn for w in want):
        print(dn.split('(')[0]); print('   ',{x:c[x] for x in keys if c[x]}, 'other ds:',{x:v for x,v in c.items() if x.startswith('ds_') and x not in keys})

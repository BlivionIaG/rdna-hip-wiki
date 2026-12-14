import re,sys
s=open(sys.argv[1]).read()
for name in ['k_loop_rt','k_loop_fast','k_loop_carry']:
    b=s[s.find(name+':'):]; b=b[:b.find('.Lfunc_end')]
    blocks=re.split(r'^(\.LBB\S+):', b, flags=re.M)
    for i in range(1,len(blocks),2):
        lab=blocks[i]; body=blocks[i+1]
        if re.search(r's_cbranch\S*\s+'+re.escape(lab)+r'\b', body):
            ins=[l.strip() for l in body.split('\n') if l.strip() and not l.strip().startswith(('.',';'))]
            print(name,'loop',lab,'insts',len(ins),'valu',sum(l.startswith('v_') for l in ins),'rcp_iflag',sum('rcp_iflag' in l for l in ins),'mul_hi',sum('mul_hi' in l for l in ins),'mul_lo',sum('mul_lo' in l for l in ins),'cndmask',sum('cndmask' in l for l in ins))

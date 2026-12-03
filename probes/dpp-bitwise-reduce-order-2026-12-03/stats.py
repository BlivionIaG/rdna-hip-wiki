import re,sys
def stats(asm):
    body=asm.split("\nk:",1)[1].split("s_endpgm",1)[0] if "\nk:" in asm else asm
    code=[l.strip() for l in body.split("\n") if l.strip() and not l.strip().startswith((";",".","_")) and not l.strip().endswith(":")]
    # body of k only
    g=lambda p: len([l for l in code if re.match(p,l)])
    vg=re.search(r"; NumVgprs: (\d+)",asm); oc=re.search(r"; Occupancy: (\d+)",asm); sg=re.search(r"; NumSgprs: (\d+)",asm)
    return dict(insts=len(code), bperm=g(r"ds_bpermute"), swz=g(r"ds_swizzle"), lgkm=g(r"s_waitcnt.*lgkmcnt"),
      dpp=len([l for l in code if "_dpp" in l or "quad_perm" in l or "row_" in l]), px16=g(r"v_permlanex16"), pl16=g(r"v_permlane16"),
      mbcnt=g(r"v_mbcnt"), cnd=g(r"v_cndmask"), vgpr=vg and int(vg.group(1)), sgpr=sg and int(sg.group(1)), occ=oc and int(oc.group(1)))
if __name__=="__main__":
    for f in sys.argv[1:]: print(f, stats(open(f).read()))

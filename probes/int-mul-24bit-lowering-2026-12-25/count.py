import re, sys

asm = open(sys.argv[1]).read()
cur = None
funcs = {}
for line in asm.splitlines():
    m = re.match(r"^(_Z\d+(k_[a-zA-Z0-9_]+)\w*):", line)
    if m:
        # Strip C++ parameter mangling after the length-prefixed function name
        lm = re.match(r"^_Z(\d+)", line)
        nlen = int(lm.group(1))
        name = line[len(lm.group(0)):len(lm.group(0)) + nlen]
        cur = name
        funcs[cur] = {
            "vgpr": 0, "sgpr": 0, "lds": 0, "scratch": 0,
            "valu": 0, "qmul": 0, "qhi": 0, "qmad64": 0,
            "m24": 0, "mad24": 0, "m16": 0, "smul": 0,
        }
        continue
    if not cur:
        continue
    if ".amdhsa_next_free_vgpr" in line:
        funcs[cur]["vgpr"] = int(line.split()[-1])
    elif ".amdhsa_next_free_sgpr" in line:
        funcs[cur]["sgpr"] = int(line.split()[-1])
    elif ".amdhsa_group_segment_fixed_size" in line:
        funcs[cur]["lds"] = int(line.split()[-1])
    elif ".amdhsa_private_segment_fixed_size" in line:
        funcs[cur]["scratch"] = int(line.split()[-1])
    s = line.strip()
    if s.startswith("v_"):
        op = s.split()[0]
        funcs[cur]["valu"] += 1
        if re.match(r"^v_mul_(hi_)?[ui]32_[ui]24", op):
            funcs[cur]["m24"] += 1
        elif re.match(r"^v_mad_[ui]32_[ui]24", op):
            funcs[cur]["mad24"] += 1
        elif re.match(r"^v_mul_lo_[ui]32", op):
            funcs[cur]["qmul"] += 1
        elif re.match(r"^v_mul_hi_[ui]32", op):
            funcs[cur]["qhi"] += 1
        elif re.match(r"^v_mad_[ui]64_[ui]32", op):
            funcs[cur]["qmad64"] += 1
        elif re.match(r"^v_mul_lo_u16", op):
            funcs[cur]["m16"] += 1
    elif s.startswith("s_mul"):
        funcs[cur]["smul"] += 1

print(f"{'kernel':26s} {'VGPR':>4s} {'SGPR':>4s} {'LDS':>4s} {'SCR':>4s} {'VALU':>4s} {'qMUL':>4s} {'qHI':>3s} {'qM64':>4s} {'M24':>3s} {'MAD24':>5s} {'M16':>3s} {'sMUL':>4s}")
for k, d in funcs.items():
    print(f"{k:26s} {d['vgpr']:4d} {d['sgpr']:4d} {d['lds']:4d} {d['scratch']:4d} {d['valu']:4d} {d['qmul']:4d} {d['qhi']:3d} {d['qmad64']:4d} {d['m24']:3d} {d['mad24']:5d} {d['m16']:3d} {d['smul']:4d}")

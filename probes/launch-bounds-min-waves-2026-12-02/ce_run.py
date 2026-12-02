import json, urllib.request, re, hashlib
src = open('ce_src.hip').read()
variants = [("(512)", "amdgpu_flat_work_group_size(1,512)"), ("(512,1)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(1)"),
            ("(512,2)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(2)"), ("(512,4)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(4)"),
            ("(512,6)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(6)"), ("(512,7)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(7)"),
            ("(512,8)", "amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(8)")]
out = {}
for name, attr in variants:
    body = '#define LB __attribute__((' + attr + '))\n' + src
    req = {"source": body, "options": {"userArguments": "-x hip --offload-arch=gfx1030 --cuda-device-only -nogpulib -nogpuinc -O3 -S -fms-extensions",
           "filters": {"binary": False, "commentOnly": False, "directives": False, "labels": False, "demangle": False}}}
    r = urllib.request.Request("https://godbolt.org/api/compiler/clang-rocm-71400/compile", data=json.dumps(req).encode(), headers={"Content-Type": "application/json", "Accept": "application/json"})
    j = json.load(urllib.request.urlopen(r, timeout=120))
    asm = "\n".join(l.get("text", "") for l in j.get("asm", []))
    if j.get("code") != 0:
        print(name, "ERR", "\n".join(l.get("text","") for l in j.get("stderr", []))[:800]); continue
    open("ce_"+name.strip("()").replace(",","_")+".s","w").write(asm)
    stats = re.findall(r"; (NumVgprs|ScratchSize|Occupancy): (\d+)", asm)
    spills = re.findall(r"\.vgpr_spill_count:\s+(\d+)", asm)
    code = "\n".join(l for l in asm.split("\n") if not l.lstrip().startswith(";"))
    print(name, stats, "spills", spills, "dot2c", asm.count("v_dot2c_f32_f16"), "code_md5", hashlib.md5(code.encode()).hexdigest()[:12])

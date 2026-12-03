# Compile reduce_probe.hip on Compiler Explorer for gfx1030 and save asm per compiler/variant.
import json, urllib.request, sys
src = open('reduce_probe.hip').read()
compilers = sys.argv[1].split(',') if len(sys.argv) > 1 else ["clang-rocm-71400", "clang-rocm-100000", "clang_trunk"]
variants = [int(x) for x in (sys.argv[2].split(",") if len(sys.argv) > 2 else "0,1,2,3,4,5,6,7,10,11".split(","))]
for cid in compilers:
    for v in variants:
        req = {"source": src, "options": {"userArguments": f"-x hip --offload-arch=gfx1030 --cuda-device-only -nogpulib -nogpuinc -O3 -g0 -S -DVARIANT={v}",
               "filters": {"binary": False, "commentOnly": False, "directives": False, "labels": False, "demangle": False}}}
        r = urllib.request.Request(f"https://godbolt.org/api/compiler/{cid}/compile", data=json.dumps(req).encode(),
                                   headers={"Content-Type": "application/json", "Accept": "application/json"})
        j = json.load(urllib.request.urlopen(r, timeout=180))
        if j.get("code") != 0:
            print(cid, v, "ERR", "\n".join(l.get("text", "") for l in j.get("stderr", []))[:600]); continue
        open(f"ce_{cid}_v{v}.s", "w").write("\n".join(l.get("text", "") for l in j.get("asm", [])))
        print(cid, v, "ok")

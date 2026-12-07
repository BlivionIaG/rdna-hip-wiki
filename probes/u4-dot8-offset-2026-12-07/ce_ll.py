# ROCm 7.14 device IR for dot8_probe.hip (NOHIP path) via Compiler Explorer -> ce_clang-rocm-71400.ll
import json,urllib.request
src=open('dot8_probe.hip').read(); cid='clang-rocm-71400'
body={"source":src,"options":{"userArguments":"-x hip --offload-arch=gfx1030 -O3 --offload-device-only -nogpulib -nogpuinc -fms-extensions -DNOHIP -g0 -S -emit-llvm","filters":{"binary":False,"labels":False,"directives":False,"commentOnly":False,"demangle":False,"intel":False,"libraryCode":True,"trim":False}}}
req=urllib.request.Request(f"https://godbolt.org/api/compiler/{cid}/compile",data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Accept":"application/json"})
r=json.load(urllib.request.urlopen(req,timeout=120))
open(f'ce_{cid}.ll','w').write("\n".join(x["text"] for x in r["asm"]))

import json,urllib.request,sys
src=open('int_div_nohdr.hip').read()
body={"source":src,"options":{"userArguments":"-x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S","filters":{"binary":False,"commentOnly":True,"directives":False,"labels":False,"demangle":False,"intel":False},"compilerOptions":{"skipAsm":False}},"allowStoreCodeDebug":True}
req=urllib.request.Request("https://godbolt.org/api/compiler/clang-rocm-71400/compile",data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Accept":"application/json"})
r=json.load(urllib.request.urlopen(req,timeout=120))
print("code",r.get("code"))
for l in r.get("stderr",[])[:15]: print("ERR",l.get("text"))
open('int_div_714.s','w').write("\n".join(l.get("text","") for l in r.get("asm",[])))

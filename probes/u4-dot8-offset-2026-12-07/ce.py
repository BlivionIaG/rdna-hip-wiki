# Compile dot8_probe.hip (NOHIP path) on Compiler Explorer and save asm.
import json,sys,urllib.request
cid=sys.argv[1]; src=open('dot8_probe.hip').read()
body={"source":src,"options":{"userArguments":"-x hip --offload-arch=gfx1030 -O3 --offload-device-only -nogpulib -nogpuinc -fms-extensions -DNOHIP -g0 -S",
 "filters":{"binary":False,"labels":False,"directives":False,"commentOnly":False,"demangle":False,"intel":False,"libraryCode":True,"trim":False},"compilerOptions":{"skipAsm":False}}}
req=urllib.request.Request(f"https://godbolt.org/api/compiler/{cid}/compile",data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Accept":"application/json"})
r=json.load(urllib.request.urlopen(req,timeout=120))
open(f"ce_{cid}.json","w").write(json.dumps(r))
if r.get("code"): print("rc",r["code"], "\n".join(x["text"] for x in r.get("stderr",[]))[:3000])
open(f"ce_{cid}.s","w").write("\n".join(x["text"] for x in r["asm"]))

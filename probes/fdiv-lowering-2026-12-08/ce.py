# Compile fdiv_probe.hip (NOHIP path) on Compiler Explorer for a flag set; save asm (+ IR with --ll).
import json,sys,urllib.request
cid,tag=sys.argv[1],sys.argv[2]; extra=sys.argv[3] if len(sys.argv)>3 else ""; ll="--ll" in sys.argv
src=open('fdiv_probe.hip').read()
args="-x hip --offload-arch=gfx1030 -O3 --offload-device-only -nogpulib -nogpuinc -DNOHIP -g0 -S "+extra+(" -emit-llvm" if ll else "")
body={"source":src,"options":{"userArguments":args,
 "filters":{"binary":False,"labels":False,"directives":False,"commentOnly":False,"demangle":False,"intel":False,"libraryCode":True,"trim":False},"compilerOptions":{"skipAsm":False}}}
req=urllib.request.Request(f"https://godbolt.org/api/compiler/{cid}/compile",data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Accept":"application/json"})
r=json.load(urllib.request.urlopen(req,timeout=120))
if r.get("code"): print("rc",r["code"], "\n".join(x["text"] for x in r.get("stderr",[]))[:3000])
out="\n".join(x["text"] for x in r["asm"])
if not ll: out=out.replace("\n        ","\n\t")
open(f"ce_{cid}_{tag}."+("ll" if ll else "s"),"w").write(out)

import json,sys,urllib.request
cid,src_path,tag=sys.argv[1],sys.argv[2],sys.argv[3]; extra=sys.argv[4] if len(sys.argv)>4 else ""; ll="--ll" in sys.argv
src=open(src_path).read()
args="-x hip --offload-arch=gfx1030 -O3 --cuda-device-only -g0 -S "+extra+(" -emit-llvm" if ll else "")
body={"source":src,"options":{"userArguments":args,"filters":{"binary":False,"labels":False,"directives":False,"commentOnly":False,"demangle":False,"intel":False,"libraryCode":True,"trim":False},"compilerOptions":{"skipAsm":False}}}
req=urllib.request.Request(f"https://godbolt.org/api/compiler/{cid}/compile",data=json.dumps(body).encode(),headers={"Content-Type":"application/json","Accept":"application/json"})
r=json.load(urllib.request.urlopen(req,timeout=180))
if r.get("code"): print("rc",r["code"], "\n".join(x["text"] for x in r.get("stderr",[]))[:3000])
out="\n".join(x["text"] for x in r["asm"])
if not ll: out=out.replace("\n        ","\n\t")
open(f"ce_{cid}_{tag}."+("ll" if ll else "s"),"w").write(out)

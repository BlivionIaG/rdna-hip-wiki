import json, urllib.request, sys
cid, src, out, args = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
body = {
    "source": open(src).read(),
    "options": {
        "userArguments": args,
        "filters": {"binary": False, "commentOnly": True, "directives": False, "labels": False, "demangle": False, "intel": False},
        "compilerOptions": {"skipAsm": False},
    },
    "allowStoreCodeDebug": True,
}
req = urllib.request.Request(
    f"https://godbolt.org/api/compiler/{cid}/compile",
    data=json.dumps(body).encode(),
    headers={"Content-Type": "application/json", "Accept": "application/json"},
)
r = json.load(urllib.request.urlopen(req, timeout=180))
print(cid, "code", r.get("code"))
for l in r.get("stderr", [])[:15]:
    print("ERR", l.get("text"))
open(out, "w").write("\n".join(l.get("text", "") for l in r.get("asm", [])))

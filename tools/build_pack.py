"""Builds the instance zip players import: everything under instance/, with Jade's .hmod
(downloaded by hand from https://github.com/rt-game-440/jade-horizon/releases/tag/v0.3.1 into
instance/horizon-mods/jade.hmod; it is not kept in git), and AppleSkin's
(appleskin_hzn_f1bb66f.hmod from https://github.com/iuaiti/AppleSkin-WASM/releases/tag/v1.1.1,
saved as instance/horizon-mods/appleskin_hzn.hmod).

Usage: python tools/build_pack.py out/Scraner-Horizon-11-22.zip
"""
import hashlib, os, sys, zipfile

out = sys.argv[1]
root = "instance"
if not os.path.isfile(os.path.join(root, "horizon-mods", "jade.hmod")):
    sys.exit("put Jade's jade.hmod (v0.3.1) in instance/horizon-mods/ first")
if not os.path.isfile(os.path.join(root, "horizon-mods", "appleskin_hzn.hmod")):
    sys.exit("put AppleSkin-WASM's appleskin_hzn_f1bb66f.hmod (v1.1.1) in instance/horizon-mods/ as appleskin_hzn.hmod first")
found = sorted(
    os.path.relpath(os.path.join(d, f), root).replace(os.sep, "/")
    for d, _, fs in os.walk(root) for f in fs if f != ".gitkeep"
)
first = ["horizon-mods.txt", "servers.dat"]
order = first + [n for n in found if n not in first]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    for n in order:
        z.write(os.path.join(root, n), n)
print(out, len(order), "files, sha256", hashlib.sha256(open(out, "rb").read()).hexdigest())

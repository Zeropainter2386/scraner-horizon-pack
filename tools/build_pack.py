"""Builds the instance zip players import: everything under instance/, with three .hmod files that
are not kept in git:
- instance/horizon-mods/jade.hmod: Jade built for Nightly 2026-12-04 from branch horizon-2026-12-04
  (421bfa9) of https://github.com/Zeropainter2386/jade-horizon (rt-game-440/jade-horizon#40);
  use rt-game-440's own 12-04 release instead once there is one.
- instance/horizon-mods/appleskin_hzn.hmod: AppleSkin-WASM built for 12-04 from
  https://github.com/iuaiti/AppleSkin-WASM commit 6d57a02 (unmodified); use iuaiti's own 12-04
  release instead once there is one.
- instance/horizon-mods/zoomify.hmod: zoomify-1.4.0.hmod (WebAssembly) from
  https://github.com/Zeropainter2386/zoomify-horizon/releases (release 1.4.0).

Usage: python tools/build_pack.py out/Scraner-Horizon-12-04.zip
"""
import hashlib, os, sys, zipfile

out = sys.argv[1]
root = "instance"
if not os.path.isfile(os.path.join(root, "horizon-mods", "jade.hmod")):
    sys.exit("put Jade's jade.hmod (v0.3.1) in instance/horizon-mods/ first")
if not os.path.isfile(os.path.join(root, "horizon-mods", "appleskin_hzn.hmod")):
    sys.exit("put AppleSkin-WASM's appleskin_hzn_f1bb66f.hmod (v1.1.1) in instance/horizon-mods/ as appleskin_hzn.hmod first")
if not os.path.isfile(os.path.join(root, "horizon-mods", "zoomify.hmod")):
    sys.exit("put zoomify-1.4.0.hmod in instance/horizon-mods/ as zoomify.hmod first")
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

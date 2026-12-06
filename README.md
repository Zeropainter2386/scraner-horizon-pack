# Scraner pack for Horizon

For Horizon **Nightly 2026-12-04** (Minecraft 26.3). It gives you a new Horizon instance with:
- **Scraner** (scraner.pmd.quest) already in the Multiplayer list
- **Jade**: a box at the top of the screen that names the block or mob you're looking at
- **AppleSkin**: saturation, exhaustion and food previews on the food bar, and food values in
  item tooltips (by iuaiti)
- **Zoomify**: smooth zoom (C), scroll zoom and a cinematic zoom (F6)

and, added from GitHub in step 5 (optional, pick the ones you want):
- **Customizable Player Models (CPM)**: custom player models, seen by and seeing Java CPM players
- **Mouse Tweaks**: drag and wheel shortcuts in inventories
- **World Map**: a full screen map of what you've explored (M), a minimap, cave layers and waypoints
- **Voice Chat**: talk with players nearby on Scraner, also with Java players who use Simple Voice
  Chat; push to talk is Caps Lock

## What you need
- **The Horizon launcher**, version 0.2.109-mirror.3 or newer. A mirror.2 launcher updates itself;
  an older one (0.2.108 or before) has to be downloaded again once.
  Download it and set it up as Horizon's install guide says: https://playhorizon.dev/docs/install
  Horizon's release page, with the launcher's downloads and what changed:
  https://playhorizon.dev/releases
- **Horizon Nightly 2026-12-04**. The launcher installs it for you; in its Versions list it's
  called `nightly-2026-12-03-8c40222-mirror.1` (built Dec 4, commit 8c40222).

## Install
1. Download `Scraner-Horizon-12-04.zip`. Don't unzip it.
2. Open the Horizon launcher and drag the zip onto its window (or run
   `horizon-launcher instance import Scraner-Horizon-12-04.zip`).
   A new instance called "Scraner-Horizon-12-04" appears. Your other instances aren't touched.
3. Select it, make sure it plays Nightly 2026-12-04 (`nightly-2026-12-03-8c40222-mirror.1`),
   and press Play.
4. Multiplayer > Scraner > Join.

### 5. The native mods (optional)
Horizon can't carry native mods inside an instance zip, so these come from GitHub.

**The easy way: the install script.** Download it from the same release as the zip:
`install-scraner-mods.cmd` on Windows, `install-scraner-mods.sh` on Linux or macOS. Close the
launcher, then double-click the `.cmd` (or run `sh install-scraner-mods.sh`). It asks about each
mod, installs the ones you pick into the Scraner instance and builds them, using the launcher's
own commands. If the zip is in the same folder and you haven't dropped it in yet, it imports it
first. Run it again later to update the mods.

**By hand:** with the Scraner instance selected, open **Mods > Add from GitHub**, paste a link and
confirm; repeat for each one you want:

| Mod | Link |
|---|---|
| Customizable Player Models | `https://github.com/Zeropainter2386/cpm-horizon` |
| Mouse Tweaks | `https://github.com/Zeropainter2386/mousetweaks-horizon` |
| World Map | `https://github.com/Zeropainter2386/worldmap-horizon` |
| Voice Chat | `https://github.com/Zeropainter2386/horizon-voice-chat` |

They aren't reviewed by the Horizon team, so the launcher asks you to allow native code once.
Then **Mods > Build** and Play. (Command line:
`horizon-launcher mods add-github <link> --trust-native-code`.) The launcher remembers where each
came from and can update them. If Build can't download the SDK, start the launcher with the
mirror (PowerShell):
`$env:HORIZON_SDK_BASE = "https://horizon-mirror.nikitagrimm.de"; horizon-launcher`

Tips:
- Mouse Tweaks and Zoomify: turn off Horizon's own Mouse Tweaks and Zoom in Options > Extras, or
  both act.
- CPM: press **J** to pick your model (chat names the folder for your `.cpmmodel` files),
  **K** hides other players' models, **G** opens your model's gesture menu.
- World Map: **M** opens the map, **N** shows or hides the minimap; its keys are in Options >
  Controls (World Map).
- Voice Chat: hold **Caps Lock** to talk, **V** opens its menu (microphone, groups), **U** mutes
  your microphone, **Y** turns voice chat off and on. The status shows top right.
- Each mod's settings are on Options > Mods.

To turn Jade, AppleSkin or Zoomify off: delete its line (`mod.jade:true`, `mod.appleskin_hzn:true`
or `mod.zoomify:true`) from `horizon-mods.txt` in the instance's folder. If you added the native
Zoomify (1.3.0 or older) from GitHub before, remove it (Mods page, or delete `zoomify.hmod` and
`zoomify.origin.json` from `horizon-native-mods\`) and Build once: the pack's Zoomify replaces it.

## Credits and licences
- Jade by Snownee, Horizon port by rt-game-440 (CC BY-NC-SA 4.0, non-commercial); this pack's
  12-04 build carries the small changes offered in rt-game-440/jade-horizon#40.
- Customizable Player Models by tom5454, cpm-core by Scrapper1824, Horizon port by Zeropainter2386 (MIT).
- Mouse Tweaks by YaLTeR (BSD 3-Clause), Horizon port by MCRE-Mods, mod API rewrite by Zeropainter2386.
- AppleSkin by squeek502 (Unlicense), Horizon port AppleSkin-WASM by Iuaititi (MIT),
  https://github.com/iuaiti/AppleSkin-WASM.
- Zoomify by isXander (LGPL-3.0-or-later), Horizon port by voltzz900, mod API rewrite by Zeropainter2386.
- World Map by Px228-Da-Da (MIT), mod API rewrite by Zeropainter2386.
- Horizon Voice Chat by Nirokx (MIT), port to the mod API by Zeropainter2386.

See `config/scraner-pack/CREDITS.md` inside the instance.

## This repository

`instance/` is what the zip holds (the server list, the mod switches, credits and licences),
except the Jade and AppleSkin `.hmod` files, which the release attaches inside the zip. `tools/build_pack.py` builds the
zip. `install/` holds the install scripts for the native mods (attach both to the release next to
the zip). Download the zip and the scripts from [Releases](../../releases).

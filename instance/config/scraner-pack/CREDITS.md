# Scraner pack for Horizon (Nightly 2026-12-04): credits

This pack bundles other people's work. Thanks to its authors.

## Jade for Horizon Extended 0.3.1, 12-04 build (`horizon-mods/jade.hmod`)
- Original mod: Jade by Snownee, https://github.com/Snownee/Jade
- Horizon port: rt-game-440 and the jade-horizon contributors,
  https://github.com/rt-game-440/jade-horizon (release v0.3.1, commit bee2f84)
- **Changed:** rebuilt for Nightly 2026-12-04 (SDK 8c40222) from commit 421bfa9 of
  https://github.com/Zeropainter2386/jade-horizon (branch `horizon-2026-12-04`), offered upstream as
  https://github.com/rt-game-440/jade-horizon/pull/40. The changes are the SDK pin, the settings
  struct renamed `Config` -> `JadeConfig`, and `..` in one match; Jade works the same. This file
  is replaced by rt-game-440's own 12-04 release once there is one.
- Licence: CC BY-NC-SA 4.0 (`licenses/Jade-for-Horizon-LICENSE.md`; the full source is inside the
  .hmod). The changed build is shared under the same licence. Non-commercial use only.

## AppleSkin (Horizon) 1.1.1, 12-04 build (`horizon-mods/appleskin_hzn.hmod`)
- Original mod: AppleSkin by squeek502, https://github.com/squeek502/AppleSkin (Unlicense)
- Horizon port: AppleSkin-WASM by Iuaititi, https://github.com/iuaiti/AppleSkin-WASM
- Built for Nightly 2026-12-04 from its commit 6d57a02 (the commit its own CI builds for 12-04),
  source unmodified. Replaced by iuaiti's own 12-04 release once there is one.
- Licence: MIT (`licenses/AppleSkin-WASM-LICENSE.md`; the source is inside the .hmod).

## Zoomify for Horizon 1.4.0 (`horizon-mods/zoomify.hmod`)
- Original mod: Zoomify by isXander, https://github.com/isXander/Zoomify
- Horizon port: voltzz900; mod API rewrite (a WebAssembly mod since 1.4.0) by Zeropainter2386,
  https://github.com/Zeropainter2386/zoomify-horizon (release 1.4.0)
- Licence: LGPL-3.0-or-later (`licenses/Zoomify-for-Horizon-LICENSE.md`; the source is inside the
  .hmod).

## Pack
- Server entry for scraner.pmd.quest and these switches: put together for the Scraner server.

## Native mods, installed separately from GitHub
Horizon drops native mods when it imports an instance, so these are not inside this zip. Players
add each with Mods > Add from GitHub (README step 5). Their licences are in `licenses/`.

- Customizable Player Models for Horizon 0.4.1: https://github.com/Zeropainter2386/cpm-horizon
  Customizable Player Models by tom5454 (MIT); cpm-core by Scrapper1824 (MIT); Horizon port by
  Zeropainter2386 (MIT). No player models are included.
- Mouse Tweaks for Horizon 1.3.0: https://github.com/Zeropainter2386/mousetweaks-horizon
  Mouse Tweaks by Ivan Molodetskikh (YaLTeR), BSD 3-Clause; Horizon port by MCRE-Mods
  (DeportedToHell); mod API rewrite by Zeropainter2386.
- World Map 0.8.0: https://github.com/Zeropainter2386/worldmap-horizon
  World Map by Px228-Da-Da (MIT), https://github.com/Px228-Da-Da/horizon-worldmap; mod API
  rewrite by Zeropainter2386. Support the author: https://donatello.to/luminaaa
- Horizon Voice Chat 2.0.1: https://github.com/Zeropainter2386/horizon-voice-chat (release 2.0.1)
  Horizon Voice Chat by Nirokx (MIT), https://github.com/Nirokx/horizon-voice-chat; port to the mod
  API by Zeropainter2386. Works with servers running Simple Voice Chat (unofficial). Default keys:
  push to talk Caps Lock, menu V, mute U, voice chat off/on Y.

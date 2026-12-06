# Changelog

## v3 (Nightly 2026-12-04)
- For Nightly 2026-12-04: `Scraner-Horizon-12-04.zip`.
- Jade: a 12-04 build of rt-game-440's 0.3.1 with the small changes offered upstream in
  rt-game-440/jade-horizon#40 (0.3.1 itself doesn't load on 12-04).
- AppleSkin: iuaiti's AppleSkin-WASM 1.1.1 built for 12-04 from its commit 6d57a02, unmodified.
- **Zoomify 1.4.0 is now inside the zip and on**: it became a WebAssembly mod, so it no longer
  needs Add from GitHub or Build. Remove the native Zoomify if you added it before.
- README step 5: Customizable Player Models 0.4.1, Mouse Tweaks 1.3.0 (both for 12-04), and new: **World Map 0.8.0** and **Horizon Voice Chat 2.0.1** (mute U, voice chat off/on
  Y, so its keys don't clash with CPM or World Map).
- **Install script** (`install-scraner-mods.cmd` for Windows, `install-scraner-mods.sh` for Linux and
  macOS, on the release): asks which native mods you want, adds them to the Scraner instance from
  GitHub and builds them, with the launcher's own commands. It imports the zip first if needed.

## v2 (Nightly 2026-11-22, never released; folded into v3)
- AppleSkin is now iuaiti's AppleSkin-WASM 1.1.1, inside the zip and on by default
  (`mod.appleskin_hzn:true`). It replaces our AppleSkin 0.2.0 from README step 5; remove that one
  if you added it, or both draw on the food bar.

## v1 (Nightly 2026-11-22)
- New instance with Scraner (scraner.pmd.quest) in the server list and Jade 0.3.1.
- README step 5: Customizable Player Models 0.3.2, Mouse Tweaks 1.2.1, AppleSkin 0.2.0 and
  Zoomify 1.2.0, added with the launcher's Add from GitHub (native mods can't ride in an
  instance zip). Their credits and licences are in `config/scraner-pack/`.

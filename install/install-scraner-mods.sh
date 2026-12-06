#!/bin/sh
# Scraner pack for Horizon: adds the pack's native mods to the Scraner instance and builds them.
#
# It only runs the Horizon launcher's own commands, the same as Mods > Add from GitHub and
# Mods > Build in its window:
#   horizon-launcher instance import <zip>         (only if the instance isn't there yet)
#   horizon-launcher mods add-github <link> --instance <instance> --trust-native-code
#   horizon-launcher native-build --instance <instance> --trust-native-code
#
# Usage: sh install-scraner-mods.sh [instance name]
# Set HORIZON_LAUNCHER to the launcher's path if it isn't found (an AppImage works too).
# Set SCRANER_DRY_RUN=1 to print the commands instead of running them.
set -u

INSTANCE="${1:-Scraner-Horizon-12-04}"
HERE=$(cd "$(dirname "$0")" && pwd)
ZIP="$HERE/Scraner-Horizon-12-04.zip"

run() {
    if [ "${SCRANER_DRY_RUN:-}" = 1 ]; then
        echo "[dry run] $*"
    else
        "$@"
    fi
}
ask() { # ask "question": 0 for yes
    printf '%s [y/N] ' "$1"
    read -r answer || answer=
    case "$answer" in [Yy]*) return 0 ;; *) return 1 ;; esac
}

echo "Scraner pack for Horizon: native mods"
echo "====================================="
echo

# --- The launcher ----------------------------------------------------------------------------
LAUNCHER="${HORIZON_LAUNCHER:-}"
if [ -z "$LAUNCHER" ]; then
    for c in "$(command -v horizon-launcher 2>/dev/null)" \
        "$HOME/.local/bin/horizon-launcher" \
        "/Applications/Horizon Launcher.app/Contents/MacOS/horizon-launcher"; do
        if [ -n "$c" ] && [ -x "$c" ]; then LAUNCHER="$c"; break; fi
    done
fi
if [ -z "$LAUNCHER" ]; then
    echo "Can't find the Horizon launcher. Run this again with its path, for example:"
    echo "  HORIZON_LAUNCHER=~/Downloads/horizon-launcher-linux-x86_64.AppImage sh $0"
    exit 1
fi
echo "Launcher: $LAUNCHER"
echo "Close the launcher's window (and the game) before going on: both write its settings."
echo

# --- The instance ----------------------------------------------------------------------------
if ! "$LAUNCHER" instance list 2>/dev/null | grep -qF -- "$INSTANCE ("; then
    if [ -f "$ZIP" ]; then
        echo "There's no instance \"$INSTANCE\" yet. I can import it from"
        echo "  $ZIP"
        ask "Import it now?" || exit 0
        run "$LAUNCHER" instance import "$ZIP" || { echo "The import failed: see the lines above."; exit 1; }
    else
        echo "There's no instance \"$INSTANCE\". Drag Scraner-Horizon-12-04.zip onto the launcher"
        echo "first, or put the zip next to this file, then run this again."
        exit 1
    fi
fi
echo "Instance: $INSTANCE"
echo

# --- Ask once --------------------------------------------------------------------------------
echo "These are NATIVE mods: compiled Rust that runs with your rights, not reviewed by the"
echo "Horizon team. Each one's source is on its GitHub page. Going on turns on \"allow native"
echo "mods\" in the launcher (you can turn it off again in its Settings, Storage)."
echo
ask "Go on?" || exit 0
echo

# --- Pick and install ------------------------------------------------------------------------
done_n=0
failed_n=0
while IFS='|' read -r name link <&3; do
    if ask "Install $name?"; then
        if run "$LAUNCHER" mods add-github "$link" --instance "$INSTANCE" --trust-native-code </dev/null; then
            done_n=$((done_n + 1))
        else
            echo "  FAILED: $link"
            failed_n=$((failed_n + 1))
        fi
    else
        echo "  skipped"
    fi
    echo
done 3<<'EOF'
Customizable Player Models (J model, K others, G gestures)|https://github.com/Zeropainter2386/cpm-horizon
Mouse Tweaks (inventory drags and wheel)|https://github.com/Zeropainter2386/mousetweaks-horizon
Zoomify (C zoom, F6 cinematic zoom)|https://github.com/Zeropainter2386/zoomify-horizon
World Map (M map, N minimap)|https://github.com/Zeropainter2386/worldmap-horizon
Voice Chat (Caps Lock talk, V menu, U mute, Y off/on)|https://github.com/Zeropainter2386/horizon-voice-chat
EOF

if [ "$done_n" = 0 ]; then
    echo "Nothing installed, so nothing to build."
    exit 0
fi

# --- Build -----------------------------------------------------------------------------------
echo "Building the native mods for \"$INSTANCE\". The first build can take several minutes."
if ! run "$LAUNCHER" native-build --instance "$INSTANCE" --trust-native-code; then
    echo
    echo "The build failed: see the lines above. You can also open the launcher and press"
    echo "Mods > Build there."
    exit 1
fi
echo
echo "Done: $done_n mod(s) installed and built, $failed_n failed."
echo "Open the launcher, select \"$INSTANCE\" and press Play."
echo "To update them later, run this file again: it installs each mod's latest release."

#!/usr/bin/env bash
# Runs inside the build chroot after all packages are installed, so it can patch
# files owned by packages without tripping pacman's file-conflict checks.
set -euo pipefail

# Make the BringOS wallpaper package the default Plasma wallpaper for new users.
# Plasma's look-and-feel "Image" key names an installed wallpaper package.
shopt -s nullglob
for defaults in /usr/share/plasma/look-and-feel/org.kde.breeze*.desktop/contents/defaults; do
    sed -i 's|^Image=.*|Image=BringOS|' "$defaults"
    echo "BringOS: default wallpaper set in ${defaults}"
done

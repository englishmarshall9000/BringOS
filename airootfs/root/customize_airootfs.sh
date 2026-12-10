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

# Plasma's image wallpaper defaults to FillMode 2 ("Scaled and cropped").
# 0 is "Scaled", i.e. the image is stretched to fill the screen.
image_config=/usr/share/plasma/wallpapers/org.kde.image/contents/config/main.xml
if [[ -f ${image_config} ]]; then
    sed -i '/<entry name="FillMode"/,/<\/entry>/ s|<default>2</default>|<default>0</default>|' "${image_config}"
    echo "BringOS: default wallpaper fill mode set to Scaled in ${image_config}"
fi

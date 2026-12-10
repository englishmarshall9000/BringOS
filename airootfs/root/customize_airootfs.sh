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

# Install the vendored Calamares package (AUR build) into the live image.
# The build chroot has no pacman keyring (archiso pacstraps with -G), so this
# step verifies packages over HTTPS instead of with signatures.
calamares_pkg=$(ls /usr/local/share/bringos/calamares-*.pkg.tar.zst 2>/dev/null | head -1)
if [[ -n ${calamares_pkg} ]]; then
    bringos_pacman_conf=/tmp/bringos-pacman.conf
    sed -e 's/^SigLevel.*/SigLevel = Never/' \
        -e 's/^LocalFileSigLevel.*/LocalFileSigLevel = Never/' \
        /etc/pacman.conf > "${bringos_pacman_conf}"
    pacman -S --needed --noconfirm --config "${bringos_pacman_conf}" kpmcore libpwquality yaml-cpp
    pacman -U --noconfirm --config "${bringos_pacman_conf}" "${calamares_pkg}"
    echo "BringOS: installed Calamares from ${calamares_pkg}"
    rm -f "${calamares_pkg}" "${bringos_pacman_conf}"
fi

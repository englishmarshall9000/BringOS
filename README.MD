# BringOS

**A custom Arch Linux-based distribution featuring the KDE Plasma desktop environment.**

BringOS is an independent Linux distribution built on Arch Linux, designed to provide a straightforward, customisable desktop experience.

## Features

- **Arch Linux base** – Rolling-release foundation.
- **KDE Plasma Desktop** – Modern, customisable desktop environment.
- **SDDM** – Plasma's display manager, with automatic login.
- **Dolphin** – Graphical file manager.
- **Konsole** – Terminal emulator.
- **Firefox** – Web browsing out of the box.
- **NetworkManager** – Network and Wi-Fi management.
- **PipeWire** – Modern audio support.
- **BringOS wallpapers** – Bundled and used for the desktop by default.
- **Customisable** – Designed to be developed and expanded.

## Live user

BringOS logs straight into the desktop:

- **User:** `bringus`
- **Password:** `bringus`

The account is created at boot by `create-bringus-user.service`, added to the `wheel` group with sudo access, and then logged in automatically by SDDM. Change the password at any time with `passwd`.

## Wallpapers

Four BringOS wallpapers are installed in `/usr/share/backgrounds/BringOS/`, and `wallpaper4.jpg` is included as the Plasma wallpaper package `BringOS`, which is the desktop default.

To use the others, open the wallpaper settings, click **Add**, navigate to `/usr/share/backgrounds`, click `wallpaper1.jpg`, shift+click `wallpaper3.jpg`, and add them. They will then appear at the bottom of the list.

## Building

### Requirements

- Arch Linux
- Git
- Archiso
- Internet connection
- Sufficient disk space (roughly 10 GB for the work directory plus the ISO)

Install the requirements:

```bash
sudo pacman -S --needed git archiso
```

### Clone the repository

```bash
git clone https://github.com/englishmarshall9000/BringOS.git
cd BringOS
```

### Build the ISO

```bash
sudo mkarchiso -v -w ~/bringos-work -o ~/ISOs .
```

Archiso 92 and newer also supports building as a regular user, without `sudo`:

```bash
mkarchiso -v -w ~/bringos-work -o ~/ISOs .
```

The resulting ISO is written to `~/ISOs` as `BringOS-<build date>-<version date>-x86_64.iso`.

### Booting it

Attach the ISO to a virtual machine (for example with virt-manager) or write it to a USB stick and boot it. The system starts SDDM, which logs in automatically as `bringus`.

Prebuilt ISOs are published on the [Releases](https://github.com/englishmarshall9000/BringOS/releases) page. GitHub limits release assets to 2 GiB, so the larger images are uploaded in parts and must be rejoined with `cat` before use; the release notes give the exact command and checksum.

## Repository layout

- `packages.x86_64`, `packages.aarch64` – package lists per architecture.
- `profiledef.sh` – archiso profile settings and file permissions.
- `airootfs/` – files copied into the live system: configuration, services, wallpapers and the live user setup.
- `syslinux/`, `grub/`, `efiboot/` – bootloader configuration.

The desktop configuration currently targets `x86_64`; the `aarch64` package list does not include Plasma or SDDM yet.

## Project Status

BringOS is currently under development. Features, packages and configuration are subject to change.

## Contributing

Contributions, bug reports and suggestions are welcome.

Feel free to open an issue or submit a pull request.

## Disclaimer

BringOS is an independent project based on Arch Linux.

BringOS is not affiliated with, endorsed by, or associated with:
- Arch Linux
- Bringus Studios

All trademarks and names belong to their respective owners.

## License

BringOS is licensed under the MIT License.

You are free to use, modify, distribute and redistribute this project, provided that the original copyright and license notice are included.

See [LICENCE](LICENCE) for details.

Copyright (c) 2026 Marshall English

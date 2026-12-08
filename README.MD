# BringOS

**A custom Arch Linux-based distribution featuring the XFCE desktop environment.**

BringOS is an independent Linux distribution built on Arch Linux, designed to provide a straightforward, customisable desktop experience.

## Features

- **Arch Linux base** – Rolling-release foundation.
- **XFCE Desktop** – Lightweight and familiar desktop environment.
- **Firefox** – Web browsing out of the box.
- **NetworkManager** – Network and Wi-Fi management.
- **Thunar** – Graphical file manager.
- **PipeWire** – Modern audio support.
- **Customisable** – Designed to be developed and expanded.

## Building

### Requirements

- Arch Linux
- Git
- Archiso
- Internet connection
- Sufficient disk space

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
sudo mkarchiso -v -w /tmp/bringos-work -o ~/ISOs .
```

The resulting ISO will be placed in `~/ISOs`.

## Project Status

BringOS is currently under development. Features, packages and configuration are subject to change.

## Contributing

Contributions, bug reports and suggestions are welcome.

Feel free to open an issue or submit a pull request.

# User

The default user is "bringus" with password "bringus" (currently not working (service to create fails) but can use root instead (no pass))

## Disclaimer

BringOS is an independent project based on Arch Linux.

BringOS is not affiliated with, endorsed by, or associated with:
- Arch Linux
- Bringus Studios

All trademarks and names belong to their respective owners.
## License

BringOS is licensed under the MIT License.

You are free to use, modify, distribute and redistribute this project, provided that the original copyright and license notice are included.

See [LICENSE](LICENSE) for details.

Copyright (c) 2026 Marshall English

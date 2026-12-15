# Linux Toulfih

A lightweight Debian-based Linux distribution designed for Android devices, running through Termux and PRoot without root access.

## Features
- Debian 13 (Trixie) base
- XFCE 4.20 desktop environment
- Custom Toulfih branding
- Falkon web browser
- Fastfetch with custom logo

## Requirements
- Android device with ARM64 architecture
- Termux (from F-Droid)
- Termux:X11 (from F-Droid)

## Installation
1. Install Termux and Termux:X11.
2. Run in Termux:
   pkg update && pkg install -y wget curl tar zstd proot-distro
3. Download RootFS:
   wget https://github.com/Toulfih-dev/Linux-Toulfih/releases/download/v1.0/Linux-Toulfih-1.0-arm64.tar.zst
4. Extract:
   mkdir -p $PREFIX/var/lib/proot-distro/containers/debian/rootfs
   tar --zstd -xvf Linux-Toulfih-1.0-arm64.tar.zst -C $PREFIX/var/lib/proot-distro/containers/debian/rootfs --strip-components=1
5. Enter terminal:
   proot-distro login debian --shared-tmp -- toulfih
6. Start GUI:
   termux-x11 :0 -ac &
   proot-distro login debian --shared-tmp -- bash -c "export DISPLAY=:0; export XDG_RUNTIME_DIR=/tmp; toulfih gui"

## Usage
- toulfih -> Terminal
- toulfih gui -> XFCE desktop
- toulfih info -> System info
- toulfih check -> Environment check

## License
MIT

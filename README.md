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
1. Install Termux and Termux:X11 from F-Droid.
2. Open Termux and run this single command:

   curl -sL https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/install.sh | bash

3. After installation, start the terminal:

   toulfih

4. To start the GUI:

   toulfih xfcf

## Usage
- toulfih -> Terminal
- toulfih xfcf -> XFCE desktop
- toulfih info -> System info
- toulfih check -> Environment check

## License
MIT

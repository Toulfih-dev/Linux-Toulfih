#!/data/data/com.termux/files/usr/bin/bash
# ==========================================
# Linux Toulfih - Installer v2.0
# ==========================================
# One-command installer for Linux Toulfih.
# ==========================================

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

# Configuration
ROOTFS_URL="https://github.com/Toulfih-dev/Linux-Toulfih/releases/download/v1.0/Linux-Toulfih-1.0-arm64.tar.zst"
ROOTFS_DIR="$PREFIX/var/lib/proot-distro/containers/debian/rootfs"
TMP_DIR="$PREFIX/tmp/toulfih-install"
LAUNCHER_SRC="$PREFIX/share/toulfih/launcher/toulfih"
LAUNCHER_DEST="$PREFIX/bin/toulfih"

echo -e "${GREEN}=== Linux Toulfih Installer v2.0 ===${NC}"

# 1. Install required packages
echo -e "${CYAN}[+] Checking and installing dependencies...${NC}"
pkg update -y > /dev/null 2>&1
pkg install -y curl tar zstd proot-distro > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo -e "${RED}[!] Failed to install dependencies.${NC}"
    exit 1
fi
echo -e "${GREEN}[+] Dependencies installed.${NC}"

# 2. Create temporary directory
mkdir -p "$TMP_DIR"

# 3. Check if RootFS already exists
if [ -d "$ROOTFS_DIR" ]; then
    echo -e "${YELLOW}[!] RootFS already exists. Skipping download.${NC}"
else
    echo -e "${CYAN}[+] Downloading RootFS (668 MB)...${NC}"
    echo -e "${CYAN}    This may take a while.${NC}"
    
    if ! curl -L -o "$TMP_DIR/rootfs.tar.zst" "$ROOTFS_URL"; then
        echo -e "${RED}[!] Failed to download RootFS.${NC}"
        rm -rf "$TMP_DIR"
        exit 1
    fi
    
    echo -e "${CYAN}[+] Extracting RootFS...${NC}"
    mkdir -p "$ROOTFS_DIR"
    tar --zstd -xvf "$TMP_DIR/rootfs.tar.zst" -C "$ROOTFS_DIR" --strip-components=1
    
    if [ $? -ne 0 ]; then
        echo -e "${RED}[!] Failed to extract RootFS.${NC}"
        rm -rf "$TMP_DIR"
        exit 1
    fi
    
    rm -f "$TMP_DIR/rootfs.tar.zst"
    echo -e "${GREEN}[+] RootFS extracted successfully.${NC}"
fi

# 4. Install launcher
echo -e "${CYAN}[+] Installing launcher...${NC}"
if [ -f "$LAUNCHER_SRC" ]; then
    cp "$LAUNCHER_SRC" "$LAUNCHER_DEST"
    chmod +x "$LAUNCHER_DEST"
    echo -e "${GREEN}[+] Launcher installed to $LAUNCHER_DEST.${NC}"
else
    echo -e "${YELLOW}[!] Launcher not found at $LAUNCHER_SRC.${NC}"
    echo -e "${YELLOW}[!] Please make sure the launcher is in the repository.${NC}"
fi

# 5. Check for Termux:X11
echo -e "${CYAN}[+] Checking for Termux:X11...${NC}"
if ! command -v termux-x11 &> /dev/null; then
    echo -e "${YELLOW}[!] Termux:X11 is not installed.${NC}"
    echo -e "${YELLOW}[!] Please install it from F-Droid:${NC}"
    echo -e "${CYAN}    https://f-droid.org/en/packages/com.termux.x11/${NC}"
fi

# 6. Cleanup
rm -rf "$TMP_DIR"

# 7. Success message
echo -e "${GREEN}=== Installation Complete! ===${NC}"
echo -e "${YELLOW}Type 'toulfih' to enter the terminal.${NC}"
echo -e "${YELLOW}Type 'toulfih xfcf' to start the GUI.${NC}"
echo -e "${YELLOW}Note: Make sure Termux:X11 is running before starting the GUI.${NC}"

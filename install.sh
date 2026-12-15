#!/data/data/com.termux/files/usr/bin/bash
# ==========================================
# Linux Toulfih - Installer
# ==========================================
# This script downloads the RootFS and installs the launcher.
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
LAUNCHER_SRC="$PREFIX/share/toulfih/launcher/toulfih"
LAUNCHER_DEST="$PREFIX/bin/toulfih"

echo -e "${GREEN}=== Linux Toulfih Installer ===${NC}"

# Check if RootFS already exists
if [ -d "$ROOTFS_DIR" ]; then
    echo -e "${YELLOW}[!] RootFS already exists. Skipping download.${NC}"
else
    echo -e "${CYAN}[+] Downloading RootFS from GitHub Releases...${NC}"
    echo -e "${CYAN}    This may take a while (1.5 - 2 GB).${NC}"
    
    # Download RootFS
    if ! curl -L -o /tmp/toulfih-rootfs.tar.zst "$ROOTFS_URL"; then
        echo -e "${RED}[!] Failed to download RootFS.${NC}"
        exit 1
    fi
    
    echo -e "${CYAN}[+] Extracting RootFS...${NC}"
    mkdir -p "$ROOTFS_DIR"
    tar --zstd -xvf /tmp/toulfih-rootfs.tar.zst -C "$ROOTFS_DIR" --strip-components=1
    
    # Clean up
    rm -f /tmp/toulfih-rootfs.tar.zst
    echo -e "${GREEN}[+] RootFS extracted successfully.${NC}"
fi

# Install launcher
echo -e "${CYAN}[+] Installing launcher...${NC}"
if [ -f "$LAUNCHER_SRC" ]; then
    cp "$LAUNCHER_SRC" "$LAUNCHER_DEST"
    chmod +x "$LAUNCHER_DEST"
    echo -e "${GREEN}[+] Launcher installed to $LAUNCHER_DEST.${NC}"
else
    echo -e "${RED}[!] Launcher not found at $LAUNCHER_SRC.${NC}"
    exit 1
fi

echo -e "${GREEN}=== Installation Complete! ===${NC}"
echo -e "${YELLOW}Type 'toulfih' to enter the terminal.${NC}"
echo -e "${YELLOW}Type 'toulfih xfcf' to start the GUI.${NC}"

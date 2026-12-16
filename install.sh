#!/data/data/com.termux/files/usr/bin/bash
# ==========================================
# Linux Toulfih - Installer v3.2
# ==========================================
# One-command installer with aria2, resume, SHA-256 (jq), and auto-launcher extraction.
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
ROOTFS_FILE="$TMP_DIR/rootfs.tar.zst"
LAUNCHER_SRC="$PREFIX/share/toulfih/launcher/toulfih"
LAUNCHER_DEST="$PREFIX/bin/toulfih"
RELEASE_API="https://api.github.com/repos/Toulfih-dev/Linux-Toulfih/releases/tags/v1.0"

echo -e "${GREEN}=== Linux Toulfih Installer v3.2 ===${NC}"

# 1. Install required packages
echo -e "${CYAN}[+] Checking and installing dependencies...${NC}"
pkg update -y > /dev/null 2>&1
pkg install -y aria2 curl tar zstd proot-distro jq > /dev/null 2>&1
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
    echo -e "${CYAN}[+] Downloading RootFS (668 MB) with aria2...${NC}"
    echo -e "${CYAN}    Multi-connection download. Supports resume on interruption.${NC}"

    # 3a. Fetch expected SHA-256 from GitHub API using jq
    EXPECTED_SHA=$(curl -sL "$RELEASE_API" | jq -r '.assets[] | select(.name=="Linux-Toulfih-1.0-arm64.tar.zst") | .digest' | sed 's/^sha256://')
    if [ -n "$EXPECTED_SHA" ]; then
        echo -e "${GREEN}[+] Expected SHA-256: $EXPECTED_SHA${NC}"
        CHECKSUM_ARG="--checksum=sha-256=$EXPECTED_SHA"
    else
        echo -e "${YELLOW}[!] Could not fetch SHA-256 from GitHub API. Skipping checksum verification.${NC}"
        CHECKSUM_ARG=""
    fi

    # 3b. Run aria2c
    aria2c \
        --max-connection-per-server=8 \
        --split=8 \
        --min-split-size=1M \
        --continue=true \
        --auto-save-interval=1 \
        --max-tries=0 \
        --retry-wait=5 \
        --connect-timeout=30 \
        --timeout=60 \
        --file-allocation=none \
        --auto-file-renaming=false \
        --allow-overwrite=true \
        --dir="$TMP_DIR" \
        --out="rootfs.tar.zst" \
        $CHECKSUM_ARG \
        "$ROOTFS_URL"

    ARIA_EXIT=$?
    if [ $ARIA_EXIT -ne 0 ]; then
        echo -e "${RED}[!] aria2c failed with exit code $ARIA_EXIT.${NC}"
        echo -e "${YELLOW}[!] The partial file and .aria2 control file are kept in:${NC}"
        echo -e "${CYAN}    $TMP_DIR${NC}"
        echo -e "${YELLOW}[!] Re-run the installer to resume the download.${NC}"
        exit 1
    fi

    echo -e "${CYAN}[+] Extracting RootFS...${NC}"
    mkdir -p "$ROOTFS_DIR"
    tar --zstd -xvf "$ROOTFS_FILE" -C "$ROOTFS_DIR" --strip-components=1

    if [ $? -ne 0 ]; then
        echo -e "${RED}[!] Failed to extract RootFS.${NC}"
        rm -rf "$TMP_DIR"
        exit 1
    fi

    rm -f "$ROOTFS_FILE" "$ROOTFS_FILE.aria2"
    echo -e "${GREEN}[+] RootFS extracted successfully.${NC}"
fi

# 4. Install launcher
echo -e "${CYAN}[+] Installing launcher...${NC}"

# 4a. If launcher is not in $LAUNCHER_SRC, extract it from RootFS
if [ ! -f "$LAUNCHER_SRC" ]; then
    echo -e "${YELLOW}[!] Launcher not found in $LAUNCHER_SRC. Extracting from RootFS...${NC}"
    if [ -f "$ROOTFS_DIR/usr/local/bin/toulfih" ]; then
        mkdir -p "$(dirname "$LAUNCHER_SRC")"
        cp "$ROOTFS_DIR/usr/local/bin/toulfih" "$LAUNCHER_SRC"
        chmod +x "$LAUNCHER_SRC"
        echo -e "${GREEN}[+] Launcher extracted from RootFS.${NC}"
    else
        echo -e "${RED}[!] Launcher not found in RootFS either.${NC}"
        exit 1
    fi
fi

# 4b. Copy launcher to $PREFIX/bin/
cp "$LAUNCHER_SRC" "$LAUNCHER_DEST"
chmod +x "$LAUNCHER_DEST"
echo -e "${GREEN}[+] Launcher installed to $LAUNCHER_DEST.${NC}"

# 5. Check for Termux:X11
echo -e "${CYAN}[+] Checking for Termux:X11...${NC}"
if ! command -v termux-x11 &> /dev/null; then
    echo -e "${YELLOW}[!] Termux:X11 is not installed.${NC}"
    echo -e "${YELLOW}[!] Please install it from F-Droid:${NC}"
    echo -e "${CYAN}    https://f-droid.org/en/packages/com.termux.x11/${NC}"
fi

# 6. Cleanup (only on success)
rm -rf "$TMP_DIR"

# 7. Success message
echo -e "${GREEN}=== Installation Complete! ===${NC}"
echo -e "${YELLOW}Type 'toulfih' to enter the terminal.${NC}"
echo -e "${YELLOW}Type 'toulfih xfcf' to start the GUI.${NC}"
echo -e "${YELLOW}Note: Make sure Termux:X11 is running before starting the GUI.${NC}"
#!/bin/bash
# ------------------------------------------------------------------
# [Author] Muhammad Afiq Asnawi
# [Description] Automates FFmpeg installation on AlmaLinux 8/9
#               Handles EPEL/RPMFusion repos automatically.
# ------------------------------------------------------------------

# Exit on error
set -e

echo "[INFO] Starting FFmpeg Installation Routine..."

# 1. Detect OS Version
OS_VER=$(rpm -E %{rhel})
echo "[INFO] Detected Enterprise Linux Version: $OS_VER"

if [[ "$OS_VER" != "8" && "$OS_VER" != "9" ]]; then
    echo "[ERROR] This script only supports AlmaLinux/RHEL 8 or 9."
    exit 1
fi

# 2. Enable EPEL Repository
echo "[INFO] Enabling EPEL Repository..."
dnf install -y epel-release

# 3. Enable CRB / PowerTools (Required for dependencies)
if [ "$OS_VER" == "9" ]; then
    echo "[INFO] Enabling CRB (Code Ready Builder)..."
    /usr/bin/crb enable
else
    echo "[INFO] Enabling PowerTools..."
    dnf config-manager --set-enabled powertools
fi

# 4. Install RPMFusion (Free & Non-Free)
echo "[INFO] Installing RPMFusion Repositories..."
dnf install -y --nogpgcheck https://mirrors.rpmfusion.org/free/el/rpmfusion-free-release-$OS_VER.noarch.rpm 
dnf install -y --nogpgcheck https://mirrors.rpmfusion.org/nonfree/el/rpmfusion-nonfree-release-$OS_VER.noarch.rpm

# 5. Install FFmpeg
echo "[INFO] Installing FFmpeg package..."
dnf install -y ffmpeg ffmpeg-devel

# 6. Verify Installation
if command -v ffmpeg &> /dev/null; then
    VERSION=$(ffmpeg -version | head -n 1)
    echo "[SUCCESS] FFmpeg installed successfully: $VERSION"
else
    echo "[FAIL] FFmpeg installation failed."
    exit 1
fi

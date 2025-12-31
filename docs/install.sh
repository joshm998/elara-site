#!/bin/bash
set -e

# Check if running Fedora
if [ ! -f /etc/fedora-release ]; then
    echo "Error: This installer requires Fedora Linux"
    exit 1
fi

# Don't run as root
if [ "$EUID" -eq 0 ]; then
    echo "Error: Don't run as root. Run as user, script will use sudo"
    exit 1
fi

echo "This will install Elara Desktop from COPR"
read -p "Continue? (y/n): " -n 1 -r < /dev/tty
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled"
    exit 0
fi

# Enable COPR and install
sudo dnf copr enable joshm998/elara -y
sudo dnf install elara-desktop -y

echo ""
echo "Elara Desktop install complete"

#!/bin/bash

# ----------------------------------------
# AWS CLI v2 Installer Script for Linux
# Supports x86_64 and ARM (aarch64)
# Installs with sudo if available
# ----------------------------------------

set -e

echo "=== Detecting system architecture ==="
ARCH=$(uname -m)

if [[ "$ARCH" == "x86_64" ]]; then
    URL="https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
elif [[ "$ARCH" == "aarch64" ]]; then
    URL="https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip"
else
    echo "❌ Unsupported architecture: $ARCH"
    exit 1
fi

echo "Architecture: $ARCH"
echo "Downloading AWS CLI..."

curl "$URL" -o "awscliv2.zip"

echo "Unzipping..."
unzip -q awscliv2.zip

# Check if sudo exists
if command -v sudo >/dev/null 2>&1; then
    echo "=== Installing with sudo ==="
    sudo ./aws/install
else
    echo "=== Installing WITHOUT sudo (user space install) ==="
    ./aws/install -i ~/.local/aws-cli -b ~/.local/bin

    # Add to PATH if not added
    if ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
        echo 'export PATH=$HOME/.local/bin:$PATH' >> ~/.bashrc
        echo "Added ~/.local/bin to PATH (you may need to reload your terminal)"
    fi
fi

echo "Cleaning up..."
rm -rf aws awscliv2.zip

echo "=== Installation Complete ==="
aws --version

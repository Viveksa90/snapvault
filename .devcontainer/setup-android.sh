#!/bin/bash
set -e

echo "=== SnapVault: Installing Android SDK ==="

SDK_DIR="$HOME/android-sdk"
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"

# Create SDK directory
mkdir -p "$SDK_DIR/cmdline-tools"

# Download command-line tools
echo "Downloading Android command-line tools..."
wget -q "$CMDLINE_TOOLS_URL" -O /tmp/cmdline-tools.zip

# Unpack
echo "Unpacking..."
unzip -q /tmp/cmdline-tools.zip -d /tmp/cmdline-tools-raw
mkdir -p "$SDK_DIR/cmdline-tools/latest"
mv /tmp/cmdline-tools-raw/cmdline-tools/* "$SDK_DIR/cmdline-tools/latest/"
rm -rf /tmp/cmdline-tools.zip /tmp/cmdline-tools-raw

# Accept licenses
echo "Accepting licenses..."
yes | "$SDK_DIR/cmdline-tools/latest/bin/sdkmanager" --licenses > /dev/null 2>&1

# Install SDK components
echo "Installing SDK platform and build tools..."
"$SDK_DIR/cmdline-tools/latest/bin/sdkmanager" \
    "platform-tools" \
    "platforms;android-36" \
    "build-tools;36.0.0"

# Write environment to shell profiles so it persists
echo "" >> "$HOME/.bashrc"
echo "export ANDROID_HOME=$SDK_DIR" >> "$HOME/.bashrc"
echo "export ANDROID_SDK_ROOT=$SDK_DIR" >> "$HOME/.bashrc"
echo "export PATH=\$PATH:$SDK_DIR/cmdline-tools/latest/bin:$SDK_DIR/platform-tools" >> "$HOME/.bashrc"

echo ""
echo "=== Android SDK setup complete ==="

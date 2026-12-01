
#!/usr/bin/env bash

set -euo pipefail

APP_NAME="backed"
REPO="buildwithutkarsh-cpu/backed"
BRANCH="master"
INSTALL_DIR="$HOME/.local/bin"
TARGET="$INSTALL_DIR/$APP_NAME"
SCRIPT_URL="https://raw.githubusercontent.com/$REPO/$BRANCH/backed.sh"

echo
echo "Installing Backed..."
echo

if ! command -v curl >/dev/null 2>&1 && ! command -v wget >/dev/null 2>&1; then
    echo "Error: Please install curl or wget first."
    exit 1
fi

mkdir -p "$INSTALL_DIR"

TEMP_FILE=$(mktemp)
trap 'rm -f "$TEMP_FILE"' EXIT

echo "Downloading Backed..."

if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$SCRIPT_URL" -o "$TEMP_FILE"
else
    wget -q "$SCRIPT_URL" -O "$TEMP_FILE"
fi

if [[ ! -s "$TEMP_FILE" ]]; then
    echo "Error: Downloaded file is empty."
    exit 1
fi

install -m 755 "$TEMP_FILE" "$TARGET"

echo
echo "Backed installed successfully!"
echo "Location: $TARGET"
echo

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "Add Backed to your PATH with:"
    echo 'echo '\''export PATH="$HOME/.local/bin:$PATH"'\'' >> ~/.bashrc'
    echo "Then restart your terminal."
else
    echo "Run Backed using: backed"
fi

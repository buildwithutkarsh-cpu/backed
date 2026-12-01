#!usr/bin/env bash

set -euo pipefail

APP_NAME="backed"
REPO="buildwithutkarsh-cpu/backed"
BRANCH="master"
INSTALL_DIR="$HOME/.local/bin"

SCRIPT_URL="https://raw.githubusercontent.com/$REPO/$BRANCH/backed.sh"

echo
echo "INSTALLINGGG BACKEDDDD ......."
echo

if ! command -v curl >/dev/null 2>&1 && \
   ! command -v wget >/dev/null 2>&1; then
   echo "Error:Please install curl or wget first."
   exit 1
fi

mkdir -p "$INSTALL_DIR"

TEMP_FILE=$(mktemp)
trap 'rm -f "$TEMP_FILE"' EXIT

echo "DOWNLOADING BACKEDDD ........"

if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$SCRIPT_URL" -o "$TEMP_FILE"
else
    wget -q "$SCRIPT_URL" -O "$TEMP_FILE"
fi


install -m 755 "$TEMP_FILE" "$INSTALL_DIR/$APP_NAME"

echo
echo "Backed Installed Successfully"
echo
echo "Installation Completed Successfully"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo
    echo "Add this line to your shell configuration:"
    echo 'export PATH="$HOME/.local/bin:$PATH"'
    echo
fi


echo "Run Backed using:"
echo "  backed"
echo
#!usr/bin/env bash
set -euo pipefail

APP_NAME="backed"
INSTALL_DIR="$HOME/.local/bin"
TARGET="$INSTALL_DIR/$APP_NAME"

echo
echo "Uninstalling Backed..."
echo

if [[ ! -f "$TARGET" ]]; then
    echo "Backed is not installed."
    exit 1
fi

read -r -p "Are you sure you want to uninstall Backed? [y/N]: " confirm

case "$confirm" in
    [yY][eE][sS]|[yY])
        rm -f "$TARGET"
        echo "Backed uninstalled successfully."
        ;;
    *)
        echo "Uninstallation cancelled."
        exit 0
        ;;
esac

echo

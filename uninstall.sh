
#!/usr/bin/env bash

# Backed CLI Uninstaller
# Version: 1.0.0

set -euo pipefail

APP_NAME="backed"
INSTALL_DIR="$HOME/.local/bin"
TARGET="$INSTALL_DIR/$APP_NAME"

echo
echo "Uninstalling Backed..."
echo

# Check whether Backed exists
if [[ ! -e "$TARGET" && ! -L "$TARGET" ]]; then
    echo "Backed is not installed."
    echo "Checked: $TARGET"
    exit 1
fi

# Confirmation
read -r -p "Are you sure you want to uninstall Backed? [y/N]: " confirm

case "$confirm" in
    [yY]|[yY][eE][sS])
        echo
        echo "Removing Backed..."
        rm -f "$TARGET"
        echo
        echo "Backed successfully uninstalled!"
        ;;
    *)

        echo
        echo "Uninstallation cancelled."
        exit 0
        ;;
esac

echo

#!/bin/bash
# Fix omarchy-vda PROJECT_DIR detection
set -e

GREEN='\033[0;32m'
NC='\033[0m'

echo "Fixing omarchy-vda PROJECT_DIR..."

# Find the correct extensions.json file
if [[ -f "$HOME/tools/omarchy-vda-extensions/extensions.json" ]]; then
    CORRECT_EXTENSIONS_DIR="$HOME/tools/omarchy-vda-extensions"
elif [[ -f "./extensions.json" ]]; then
    CORRECT_EXTENSIONS_DIR="$(cd .. && pwd)"
else
    echo "extensions.json not found!"
    exit 1
fi

echo "Found: $CORRECT_EXTENSIONS_DIR"

# Update the omarchy-vda file to use correct PROJECT_DIR
MANAGER_FILE="$HOME/tools/omarchy-vda-manager/bin/omarchy-vda"

if [[ ! -f "$MANAGER_FILE" ]]; then
    echo "Manager file not found: $MANAGER_FILE"
    exit 1
fi

# Check if the file has the incorrect PROJECT_DIR definition
if grep -q 'PROJECT_DIR="\$SCRIPT_DIR/../omarchy-vda-extensions"' "$MANAGER_FILE"; then
    echo "Found incorrect PROJECT_DIR in manager file"
    
    # Find the line and fix it
    # Replace the line that sets PROJECT_DIR incorrectly
    sed -i 's|^readonly PROJECT_DIR=.*|readonly PROJECT_DIR="$CORRECT_EXTENSIONS_DIR"|' "$MANAGER_FILE"
    
    echo "✅ Fixed PROJECT_DIR in manager file"
else
    echo "PROJECT_DIR looks correct in manager file"
fi

echo ""
echo "Please reload your shell:"
echo "  source ~/.bashrc"
echo ""
echo "Then test:"
echo "  omarchy-vda list"

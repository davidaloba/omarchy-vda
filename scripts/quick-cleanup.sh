#!/bin/bash
# Quick cleanup and verify
set -e

echo "Cleaning up old files..."

# Remove confusing directory/file
if [[ -f "$HOME/tools/extensions/extensions/extensions.json" ]]; then
    echo "Removing: $HOME/tools/extensions/extensions/extensions.json"
    rm -f "$HOME/tools/extensions/extensions/extensions.json"
fi

# Verify the correct file
CORRECT_FILE="$HOME/tools/omarchy-vda-extensions/extensions.json"

echo ""
echo "Verifying extensions.json..."
if [[ -f "$CORRECT_FILE" ]]; then
    echo "Found: $CORRECT_FILE"
    echo ""
    echo "Checking installed extensions:"
    cat "$CORRECT_FILE" | jq -r '.installed | keys[]' 2>/dev/null || echo "  (jq failed)"
    echo ""
    echo "Full structure:"
    cat "$CORRECT_FILE" | jq '.' 2>/dev/null || echo "  (invalid JSON)"
else
    echo "NOT FOUND: $CORRECT_FILE"
fi

echo ""
echo "Test omarchy-vda list..."
omarchy-vda list

#!/bin/bash
# Direct test of the installation

echo "=== Testing Omarchy-VDA Installation ==="
echo ""

# Remove any dangling symlink first
echo "1. Cleaning up..."
rm -f ~/.local/bin/omarchy-vda

# Run the actual install
echo "2. Running install..."
cd ~/tools/omarchy-vda-manager
bash install.sh

echo ""
echo "=== Test Complete ==="

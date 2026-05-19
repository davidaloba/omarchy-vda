#!/bin/bash
# uninstall.sh - Uninstall omarchy-vda-github extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/github"

echo "🗑️  Uninstalling omarchy-vda-github..."

# Note: We keep the config directory by default
# Remove manually if needed with: rm -rf "$CONFIG_DIR"

echo "✓ Uninstallation complete"
echo "  Config directory preserved: $CONFIG_DIR"
echo "  Remove manually if desired"

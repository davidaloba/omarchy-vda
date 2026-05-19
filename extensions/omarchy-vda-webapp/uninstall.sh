#!/bin/bash
# uninstall.sh - Uninstall omarchy-vda-webapp extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/webapp"

echo "🗑️  Uninstalling omarchy-vda-webapp..."

# Note: We keep the config directory by default
# Remove manually if needed with: rm -rf "$CONFIG_DIR"

echo "✓ Uninstallation complete"
echo "  Config directory preserved: $CONFIG_DIR"
echo "  Remove manually if desired"

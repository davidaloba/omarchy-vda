#!/bin/bash
# uninstall.sh - Uninstall omarchy-vda-vpn extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/vpn"

echo "🗑️  Uninstalling omarchy-vda-vpn..."

# Note: We keep the config directory by default
# Remove manually if needed with: rm -rf "$CONFIG_DIR"

echo "✓ Uninstallation complete"
echo "  Config directory preserved: $CONFIG_DIR"
echo "  WireGuard configs preserved: $HOME/.config/wireguard"
echo "  Remove manually if desired"

#!/bin/bash
# install.sh - Install omarchy-vda-vpn extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/vpn"
readonly WG_CONFIG_DIR="$HOME/.config/wireguard"

echo "📦 Installing omarchy-vda-vpn..."

# Create directories
mkdir -p "$CONFIG_DIR" "$WG_CONFIG_DIR"

# Create default config
if [[ ! -f "$CONFIG_DIR/vpn-config.json" ]]; then
    cat > "$CONFIG_DIR/vpn-config.json" <<'EOF'
{
  "version": "1.0.0",
  "default_config": "houston",
  "config_dir": "$HOME/.config/wireguard",
  "configs": []
}
EOF
fi

# Check if wireguard is installed
if ! command -v wg &>/dev/null && ! command -v wg-quick &>/dev/null; then
    echo "⚠️  WireGuard is not installed."
    echo "   Install with: sudo pacman -S wireguard-tools"
    echo "   or: yay -S wireguard-tools"
fi

echo "✓ Installation complete"
echo "  Config: $CONFIG_DIR/vpn-config.json"
echo "  WireGuard configs: $WG_CONFIG_DIR"
echo ""
echo "Try: omarchy-vda-vpn-toggle --help"

#!/bin/bash
# install.sh - Install omarchy-vda-webapp extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/webapp"
readonly ICON_DIR="$HOME/.local/share/applications/icons"

echo "📦 Installing omarchy-vda-webapp..."

# Create directories
mkdir -p "$CONFIG_DIR" "$ICON_DIR"

# Create default config
if [[ ! -f "$CONFIG_DIR/webapp-config.json" ]]; then
    cat > "$CONFIG_DIR/webapp-config.json" <<'EOF'
{
  "version": "1.0.0",
  "default_browser": "chromium",
  "icon_dir": "$HOME/.local/share/applications/icons",
  "desktop_dir": "$HOME/.local/share/applications",
  "apps": {}
}
EOF
fi

echo "✓ Installation complete"
echo "  Config: $CONFIG_DIR/webapp-config.json"
echo "  Icons: $ICON_DIR"
echo ""
echo "Try: omarchy-vda-webapp-install --help"

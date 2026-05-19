#!/bin/bash
# install.sh - Install omarchy-vda-github extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/github"

echo "📦 Installing omarchy-vda-github..."

# Create directories
mkdir -p "$CONFIG_DIR"

# Create default config
if [[ ! -f "$CONFIG_DIR/github-config.json" ]]; then
    cat > "$CONFIG_DIR/github-config.json" <<'EOF'
{
  "version": "1.0.0",
  "default_ownership": "all",
  "default_format": "list"
}
EOF
fi

# Check dependencies
echo "Checking dependencies..."

if ! command -v gh &>/dev/null; then
    echo "⚠️  GitHub CLI (gh) is not installed."
    echo "   Install with: sudo pacman -S github-cli"
fi

if ! command -v jq &>/dev/null; then
    echo "⚠️  jq is not installed."
    echo "   Install with: sudo pacman -S jq"
fi

# Check if gh is authenticated
if command -v gh &>/dev/null; then
    if ! gh auth status &>/dev/null; then
        echo "⚠️  GitHub CLI is not authenticated."
        echo "   Run: gh auth login --scopes repo,read:org"
    fi
fi

echo "✓ Installation complete"
echo "  Config: $CONFIG_DIR/github-config.json"
echo ""
echo "Try: omarchy-vda-github-list --help"

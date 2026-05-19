#!/bin/bash
# install.sh - Install omarchy-vda manager
# Author: David Aloba
# Version: 1.0.0

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly BIN_DIR="$HOME/.local/bin"
readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda"
readonly STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy-vda"
readonly PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
readonly EXTENSIONS_DIR="$PROJECT_DIR/extensions"

echo "🚀 Installing Omarchy-VDA Manager..."

# Create directories
mkdir -p "$BIN_DIR" "$CONFIG_DIR" "$STATE_DIR"

# Remove any existing manager link (even if dangling)
MANAGER_SYMLINK="$BIN_DIR/omarchy-vda"
if [[ -e "$MANAGER_SYMLINK" ]] || [[ -L "$MANAGER_SYMLINK" ]]; then
    echo "Removing existing manager link..."
    rm -f "$MANAGER_SYMLINK"
fi

# Make sure actual manager script is executable
chmod +x "$SCRIPT_DIR/omarchy-vda"

# Create symlink to manager
ln -sf "$SCRIPT_DIR/omarchy-vda" "$MANAGER_SYMLINK"

# Determine extensions directory
if [[ -f "../extensions.json" ]]; then
    EXTENSIONS_DIR="$(cd .. && pwd)"
elif [[ -f "$HOME/tools/omarchy-vda-extensions/extensions.json" ]]; then
    EXTENSIONS_DIR="$HOME/tools/omarchy-vda-extensions"
else
    EXTENSIONS_DIR="$(cd .. && pwd)"
fi

# Create extensions directory structure
mkdir -p "$EXTENSIONS_DIR/extensions"
mkdir -p "$EXTENSIONS_DIR/templates"

# Create extensions.json if not exists
if [[ ! -f "$EXTENSIONS_DIR/extensions.json" ]]; then
    cat > "$EXTENSIONS_DIR/extensions.json" <<'EOF'
{
  "version": "1.0.0",
  "registry": "https://github.com/davidaloba/omarchy-vda-registry",
  "extensions": {},
  "installed": {}
}
EOF
fi

# Add to PATH if needed
if ! echo "$PATH" | grep -q "$BIN_DIR"; then
    cat >> "$HOME/.bashrc" <<'EOF'

# Omarchy-VDA extensions
export PATH="$HOME/.local/bin:$PATH"
EOF
    echo "⚠️  Added ~/.local/bin to PATH in ~/.bashrc"
    echo "   Run: source ~/.bashrc"
fi

echo "✅ Manager installation complete!"
echo ""
echo "Usage:"
echo "  omarchy-vda list              # List extensions"
echo "  omarchy-vda install webapp    # Install an extension"
echo "  omarchy-vda help              # Show all commands"
echo ""
echo "To install all extensions locally, run:"
echo "  bash ~/tools/manual-install-extensions.sh"
echo ""
echo "Extensions directory: $EXTENSIONS_DIR"

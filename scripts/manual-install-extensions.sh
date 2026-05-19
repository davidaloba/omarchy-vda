#!/bin/bash
# Manual install of all omarchy-vda extensions
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }

EXTENSIONS_SOURCE="$HOME/tools/omarchy-vda-extensions/extensions"
EXTENSIONS_INSTALL="$HOME/.config/omarchy-vda/extensions"
CONFIG_DIR="$HOME/.config/omarchy-vda"
BIN_DIR="$HOME/.local/bin"

log_info "Installing all Omarchy-VDA extensions..."

# Ensure directories exist
mkdir -p "$EXTENSIONS_INSTALL" "$CONFIG_DIR" "$BIN_DIR"

# Create extensions.json if missing
if [[ ! -f "$EXTENSIONS_SOURCE/extensions.json" ]]; then
    cat > "$EXTENSIONS_SOURCE/extensions.json" <<'EOF'
{
  "version": "1.0.0",
  "registry": "https://github.com/davidaloba/omarchy-vda-registry",
  "extensions": {
    "webapp": {
      "repo": "git@github.com:davidaloba/omarchy-vda-webapp.git",
      "version": "1.0.0",
      "description": "Isolated Chromium profiles for web apps",
      "author": "David Aloba"
    },
    "vpn": {
      "repo": "git@github.com:davidaloba/omarchy-vda-vpn.git",
      "version": "1.0.0",
      "description": "WireGuard VPN toggle utility",
      "author": "David Aloba"
    },
    "github": {
      "repo": "git@github.com:davidaloba/omarchy-vda-github.git",
      "version": "1.0.0",
      "description": "Advanced GitHub repository fetcher",
      "author": "David Aloba"
    }
  },
  "installed": {}
}
EOF
fi

# Install each extension
for ext in webapp vpn github; do
    log_info "Installing: omarchy-vda-$ext"
    
    ext_src="$EXTENSIONS_SOURCE/omarchy-vda-$ext"
    ext_dest="$EXTENSIONS_INSTALL/$ext"
    
    # Copy extension files
    if [[ -d "$ext_src" ]]; then
        rm -rf "$ext_dest"
        cp -r "$ext_src" "$ext_dest"
        log_success "Copied: $ext"
    else
        log_info "Extension source not found: $ext_src"
    fi
    
    # Run extension install script
    if [[ -f "$ext_dest/install.sh" ]]; then
        cd "$ext_dest"
        bash install.sh 2>/dev/null || log_info "Install script had issues"
    fi
    
    # Create config directory
    mkdir -p "$CONFIG_DIR/$ext"
    
    # Symlink commands
    if [[ -d "$ext_dest/bin" ]]; then
        for cmd in "$ext_dest/bin"/*; do
            if [[ -f "$cmd" ]]; then
                cmd_name=$(basename "$cmd")
                chmod +x "$cmd"
                ln -sf "$cmd" "$BIN_DIR/$cmd_name"
                log_success "Symlinked: $cmd_name"
            fi
        done
    fi
done

log_success "All extensions installed!"
echo ""
echo "Next steps:"
echo "  1. Refresh your shell: source ~/.bashrc"
echo "  2. Check commands: which omarchy-vda-webapp-launch"
echo "  3. Test: omarchy-vda-vpn-toggle status"

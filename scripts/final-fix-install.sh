#!/bin/bash
# Final fix script - Properly install everything
set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }

# Step 1: Fix manager
log_info "Step 1: Installing manager..."
cd ~/tools/omarchy-vda-manager
bash install.sh
log_success "Manager installed"

# Step 2: Install all extensions manually
log_info "Step 2: Installing extensions..."

EXTENSIONS_SOURCE="$HOME/tools/omarchy-vda-extensions/extensions"
EXTENSIONS_INSTALL="$HOME/.config/omarchy-vda/extensions"
CONFIG_DIR="$HOME/.config/omarchy-vda"
BIN_DIR="$HOME/.local/bin"

# Ensure directories exist
mkdir -p "$EXTENSIONS_INSTALL" "$CONFIG_DIR"

for ext in webapp vpn github; do
    log_info "  Installing: omarchy-vda-$ext"
    
    ext_src="$EXTENSIONS_SOURCE/omarchy-vda-$ext"
    ext_dest="$EXTENSIONS_INSTALL/$ext"
    
    # Copy extension files
    if [[ -d "$ext_src" ]]; then
        rm -rf "$ext_dest"
        cp -r "$ext_src" "$ext_dest"
        log_success "    Copied: $ext"
    else
        log_error "    Extension source not found: $ext_src"
        continue
    fi
    
    # Create config directory
    mkdir -p "$CONFIG_DIR/$ext"
    
    # Create config file if missing
    if [[ ! -f "$CONFIG_DIR/$ext/${ext}-config.json" ]]; then
        cat > "$CONFIG_DIR/$ext/${ext}-config.json" <<EOF
{
  "version": "1.0.0",
  "installed_at": "$(date -Iseconds)"
}
EOF
    fi
    
    # Symlink commands
    if [[ -d "$ext_dest/bin" ]]; then
        for cmd in "$ext_dest/bin"/*; do
            if [[ -f "$cmd" ]]; then
                cmd_name=$(basename "$cmd")
                chmod +x "$cmd"
                ln -sf "$cmd" "$BIN_DIR/$cmd_name"
                log_success "    Symlinked: $cmd_name"
            fi
        done
    fi
    
    # Mark as installed in extensions.json
    # We'll do this in step 3
done

log_success "All extensions installed!"

# Step 3: Update registry
log_info "Step 3: Updating extension registry..."

REGISTRY_FILE="$EXTENSIONS_SOURCE/extensions.json"
cat > "$REGISTRY_FILE" <<'EOF'
{
  "version": "1.0.0",
  "registry": "https://github.com/davidaloba/omarchy-vda-registry",
  "extensions": {
    "webapp": {
      "repo": "git@github.com:davidaloba/omarchy-vda-webapp.git",
      "version": "1.0.0",
      "description": "Isolated Chromium profiles for web apps with custom handlers",
      "author": "David Aloba",
      "tags": ["web", "browser", "productivity", "chromium"],
      "homepage": "https://github.com/davidaloba/omarchy-vda-webapp",
      "license": "MIT"
    },
    "vpn": {
      "repo": "git@github.com:davidaloba/omarchy-vda-vpn.git",
      "version": "1.0.0",
      "description": "WireGuard VPN toggle utility with multiple config support",
      "author": "David Aloba",
      "tags": ["network", "vpn", "wireguard", "utility"],
      "homepage": "https://github.com/davidaloba/omarchy-vda-vpn",
      "license": "MIT"
    },
    "github": {
      "repo": "git@github.com:davidaloba/omarchy-vda-github.git",
      "version": "1.0.0",
      "description": "Advanced GitHub repository fetcher using GitHub CLI",
      "author": "David Aloba",
      "tags": ["git", "github", "development", "productivity"],
      "homepage": "https://github.com/davidaloba/omarchy-vda-github",
      "license": "MIT"
    }
  },
  "installed": {
    "webapp": {
      "version": "1.0.0",
      "installed_at": "$(date -Iseconds)"
    },
    "vpn": {
      "version": "1.0.0",
      "installed_at": "$(date -Iseconds)"
    },
    "github": {
      "version": "1.0.0",
      "installed_at": "$(date -Iseconds)"
    }
  }
}
EOF

log_success "Registry updated!"

# Step 4: Add to PATH
log_info "Step 4: Ensuring PATH is set..."
export PATH="$HOME/.local/bin:$PATH"

log_success "Installation complete!"
echo ""
echo "========================================"
echo "  Omarchy-VDA Ready!"
echo "========================================"
echo ""
echo "Commands now available:"
echo "  • omarchy-vda-webapp-install"
echo "  • omarchy-vda-webapp-launch"
echo "  • omarchy-vda-vpn-toggle"
echo "  • omarchy-vda-github-list"
echo "  • omarchy-vda (manager)"
echo ""
echo "Test commands:"
echo "  omarchy-vda list"
echo "  omarchy-vda-webapp-launch 'https://example.com'"
echo "  omarchy-vda-vpn-toggle status"
echo ""
log_warn "Don't forget to run: source ~/.bashrc"
log_warn "Then reload Hyprland: hyprctl reload"
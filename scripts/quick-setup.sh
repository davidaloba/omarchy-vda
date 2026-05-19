#!/bin/bash
# Quick setup script - One command to fix permissions and install everything
# Run this from anywhere: bash ~/tools/quick-setup.sh

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }

log_info "Setting up Omarchy-VDA extensions..."

# Fix permissions for all scripts
log_info "Fixing script permissions..."

chmod +x ~/tools/omarchy-vda-manager/install.sh
chmod +x ~/tools/omarchy-vda-manager/bin/omarchy-vda

chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-install
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-launch
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-handler-mail
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-handler-zoom

chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/bin/omarchy-vda-vpn-toggle

chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/bin/omarchy-vda-github-list

log_success "Permissions fixed!"

# Clean up any broken symlinks first
log_info "Cleaning up broken symlinks..."
rm -f ~/.local/bin/omarchy-vda

# Install manager
log_info "Installing manager..."
cd ~/tools/omarchy-vda-manager
bash install.sh

# Add to PATH for current session
if ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
    export PATH="$HOME/.local/bin:$PATH"
    log_warn "PATH updated for this session only"
    log_warn "Add this to your shell config for permanent:"
    echo '  export PATH="$HOME/.local/bin:$PATH"'
fi

# Install extensions (ignore errors as extensions may already be installed)
log_info "Installing extensions..."

install_extension() {
    local ext="$1"
    shift
    if omarchy-vda install "$@" 2>&1; then
        log_success "Installed: $ext"
    else
        log_warn "Extension $ext may already be installed (skipping)"
    fi
}

install_extension "webapp" --add-bindings || true
install_extension "vpn" --add-bindings || true
install_extension "github" || true

log_success "Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Refresh your shell: source ~/.bashrc"
echo "  2. Reload Hyprland: hyprctl reload"
echo "  3. Use commands from anywhere (no ~/tools needed!)"
echo ""
echo "Try:"
echo "  omarchy-vda-webapp-install 'Test' 'https://example.com' 'icon'"
echo "  omarchy-vda-vpn-toggle status"

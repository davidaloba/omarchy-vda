#!/bin/bash
# install.sh - Master installer for Omarchy-VDA Extension System
# Author: David Aloba
# Version: 1.0.0
#
# This script installs:
#   - Omarchy-VDA Manager (extension management CLI)
#   - All 3 extensions: webapp, vpn, github
#
# Usage:
#   tar -xzf omarchy-vda-v1.0.0.tar.gz
#   cd omarchy-vda-v1.0.0
#   bash install.sh

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Logging functions
log_info() { echo -e "${BLUE}ℹ${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }
log_step() { echo -e "${CYAN}▶${NC} $1"; }

# Get script directory
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Installation paths
readonly INSTALL_DIR="$HOME/.config/omarchy-vda"
readonly BIN_DIR="$HOME/.local/bin"
readonly STATE_DIR="$HOME/.local/state/omarchy-vda"

# Print banner
print_banner() {
    cat <<'EOF'
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║     ____  _   _ ____  _____ ____  ___ ____ ___ _   _      ║
║    | __ )| | | |  _ \| ____|  _ \|_ _/ ___|_ _| | | |     ║
║    |  _ \| | | | | | |  _| | |_) || | |  _ | || | | |     ║
║    | |_) | |_| | |_| | |___|  _ < | | |_| || || |_| |     ║
║    |____/ \___/|____/|_____|_| \_\___\____|___|\___/      ║
║                     _     _   _                           ║
║                    | |   | | | |                          ║
║                    | |   | | | |___ ___  _ _              ║
║                    | |   | | | / __|/ _ \| '_|             ║
║                    | |___| |_| \__ \ (_) | |              ║
║                    |______\___/|___/\___/|_|              ║
║                                                           ║
║           Modular Extension System for Omarchy Linux      ║
║                    Version 1.0.0                          ║
╚═══════════════════════════════════════════════════════════╝

EOF
}

# Check dependencies
check_dependencies() {
    log_step "Checking dependencies..."

    local deps=("git" "jq" "bash")
    local missing=()

    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &>/dev/null; then
            missing+=("$dep")
        fi
    done

    if [[ ${#missing[@]} -gt 0 ]]; then
        log_error "Missing dependencies: ${missing[*]}"
        log_info "Install with: sudo pacman -S ${missing[*]}"
        return 1
    fi

    log_success "All dependencies installed"
    return 0
}

# Create directory structure
create_directories() {
    log_step "Creating directory structure..."

    mkdir -p "$INSTALL_DIR/extensions"
    mkdir -p "$BIN_DIR"
    mkdir -p "$STATE_DIR"

    log_success "Directories created"
}

# Install manager
install_manager() {
    log_step "Installing Omarchy-VDA Manager..."

    local manager_source="$SCRIPT_DIR/manager"
    local manager_target="$INSTALL_DIR/manager"
    local manager_bin="$manager_target/bin/omarchy-vda"

    # Copy manager to INSTALL_DIR
    if [[ -d "$manager_target" ]]; then
        log_warn "Manager directory exists, backing up..."
        mv "$manager_target" "$manager_target.bak.$(date +%s)"
    fi

    cp -r "$manager_source" "$manager_target"

    # Make manager script executable
    chmod +x "$manager_bin"

    # Remove existing symlink
    rm -f "$BIN_DIR/omarchy-vda"

    # Create symlink
    ln -sf "$manager_bin" "$BIN_DIR/omarchy-vda"

    log_success "Manager installed: $BIN_DIR/omarchy-vda"
}

# Install an extension
install_extension() {
    local ext_name="$1"
    local ext_display_name="omarchy-vda-$ext_name"

    log_step "Installing extension: $ext_display_name"

    local ext_source="$SCRIPT_DIR/extensions/$ext_display_name"
    local ext_target="$INSTALL_DIR/extensions/$ext_name"

    # Check if extension exists
    if [[ ! -d "$ext_source" ]]; then
        log_error "Extension source not found: $ext_source"
        return 1
    fi

    # Copy extension
    cp -r "$ext_source" "$ext_target"

    # Check for install script
    local install_script="$ext_target/install.sh"
    if [[ -f "$install_script" ]]; then
        log_info "Running extension install script..."
        cd "$ext_target"
        bash "$install_script" || {
            log_warn "Install script had issues, but continuing..."
        }
    fi

    # Symlink commands
    local ext_bin_dir="$ext_target/bin"
    if [[ -d "$ext_bin_dir" ]]; then
        for cmd in "$ext_bin_dir"/*; do
            if [[ -f "$cmd" ]]; then
                local cmd_name
                cmd_name=$(basename "$cmd")
                chmod +x "$cmd"
                ln -sf "$cmd" "$BIN_DIR/$cmd_name"
                log_success "  → Command: $cmd_name"
            fi
        done
    fi

    # Register in extensions.json
    local registry_file="$INSTALL_DIR/extensions.json"
    local ext_meta="$ext_target/extension.json"

    if [[ -f "$ext_meta" ]]; then
        local version
        version=$(jq -r '.version' "$ext_meta" 2>/dev/null || echo "unknown")

        # Create registry if not exists
        if [[ ! -f "$registry_file" ]]; then
            cat > "$registry_file" <<'EOF'
{
  "version": "1.0.0",
  "registry": "https://github.com/davidaloba/omarchy-vda-registry",
  "extensions": {},
  "installed": {}
}
EOF
        fi

        # Register extension
        jq --arg ext "$ext_name" --arg ver "$version" \
           '.installed[$ext] = {"version": $ver, "installed_at": now}' \
           "$registry_file" > "${registry_file}.tmp" && \
           mv "${registry_file}.tmp" "$registry_file"
    fi

    log_success "Extension '$ext_display_name' installed"
}

# Install all extensions
install_all_extensions() {
    log_step "Installing extensions..."

    local extensions=("webapp" "vpn" "github")

    for ext in "${extensions[@]}"; do
        install_extension "$ext" || log_error "Failed to install: $ext"
        echo ""
    done

    log_success "All extensions installed"
}

# Update Hyprland bindings
update_hyprland_bindings() {
    log_step "Updating Hyprland keybindings..."

    local hypr_bindings="$HOME/.config/hypr/bindings.conf"

    # Check if bindings file exists
    if [[ ! -f "$hypr_bindings" ]]; then
        log_warn "Hyprland bindings file not found: $hypr_bindings"
        log_info "You can manually add keybindings later"
        return 0
    fi

    # Check if our bindings exist
    if grep -q "omarchy-vda-webapp-launch" "$hypr_bindings" 2>/dev/null; then
        log_warn "Omarchy-VDA bindings already exist"
        return 0
    fi

    # Backup
    cp "$hypr_bindings" "$hypr_bindings.bak.$(date +%s)"

    # Add header
    {
        echo ""
        echo "# Omarchy-VDA Extension Keybindings"
    } >> "$hypr_bindings"

    # Append bindings
    cat >> "$hypr_bindings" <<'EOF'

# Web App Launchers
bindd = SUPER SHIFT, W, WhatsApp Web, exec, omarchy-vda-webapp-launch whatsapp
bindd = SUPER SHIFT, G, Gmail, exec, omarchy-vda-webapp-launch gmail
bindd = SUPER SHIFT, Z, Zoom, exec, omarchy-vda-webapp-launch zoom

# VPN Toggle
bindd = SUPER, V, Toggle VPN, exec, omarchy-vda-vpn-toggle

# GitHub
bindd = SUPER SHIFT, G, GitHub List Repos, exec, omarchy-vda-github-list -o
EOF

    log_success "Keybindings added to: $hypr_bindings"
    log_info "Restart Hyprland or run: hyprctl reload"
}

# Add to PATH
add_to_path() {
    local bashrc="$HOME/.bashrc"

    if ! grep -q "$HOME/.local/bin" "$bashrc" 2>/dev/null; then
        cat >> "$bashrc" <<'EOF'

# Omarchy-VDA extensions
export PATH="$HOME/.local/bin:$PATH"
EOF
        log_success "Added ~/.local/bin to PATH in ~/.bashrc"
    fi
}

# Print post-installation info
print_post_install() {
    cat <<'EOF'

╔═══════════════════════════════════════════════════════════╗
║                    Installation Complete!                  ║
╚═══════════════════════════════════════════════════════════╝

Next Steps:

1. Reload your shell:
   source ~/.bashrc

2. Verify installation:
   omarchy-vda list

3. Test extensions:
   omarchy-vda-webapp-launch --help
   omarchy-vda-vpn-toggle status
   omarchy-vda-github-list --help

4. Manage extensions:
   omarchy-vda list                # List all extensions
   omarchy-vda install webapp      # Reinstall an extension
   omarchy-vda uninstall webapp   # Remove an extension
   omarchy-vda update-all          # Update all extensions

Documentation:
   ~/.config/omarchy-vda/manager/README.md

For help:
   omarchy-vda help

EOF
}

# Main installation
main() {
    print_banner

    # Check if running from extracted archive
    if [[ ! -f "$SCRIPT_DIR/manager/bin/omarchy-vda" ]] || \
       [[ ! -d "$SCRIPT_DIR/extensions" ]]; then
        log_error "Installation files not found!"
        log_info "Make sure you're running this script from the extracted archive directory"
        log_info "Expected: $(basename "$SCRIPT_DIR")/manager/bin/omarchy-vda"
        exit 1
    fi

    # Run installation steps
    check_dependencies || exit 1
    create_directories || exit 1
    install_manager || exit 1
    install_all_extensions || exit 1
    update_hyprland_bindings || true
    add_to_path || true

    print_post_install

    log_success "Installation complete!"
}

# Run main function
main "$@"

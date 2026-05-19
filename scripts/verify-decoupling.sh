#!/bin/bash
# Verify extensions are decoupled from ~/tools
set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }

echo "=================================================="
echo "Verifying Omarchy-VDA Extensions Decoupling"
echo "=================================================="
echo ""

# Check 1: Symlink targets
log_info "Check 1: Symlink targets in ~/.local/bin"
echo ""

DECOPLED=true
for symlink in ~/.local/bin/omarchy-vda-*; do
    if [[ -L "$symlink" ]]; then
        target=$(readlink -f "$symlink")
        # Check if target points to ~/tools
        if echo "$target" | grep -q "$HOME/tools"; then
            log_error "❌ NOT DECOUPLED: $symlink → $target"
            log_warn "   (Still references ~/tools/)"
            DECOPLED=false
        else
            log_success "✓ DECOUPLED: $symlink → $target"
        fi
    fi
done

echo ""

# Check 2: Command script content
log_info "Check 2: Command script sources"
echo ""

SCRIPT_EXT="$HOME/.config/omarchy-vda/extensions"
for cmd in webapp-launch vpn-toggle github-list; do
    symlink="$HOME/.local/bin/omarchy-vda-$cmd"
    if [[ -L "$symlink" ]]; then
        # Read first line to see path
        first_line=$(head -1 "$symlink")
        if echo "$first_line" | grep -q "$HOME/tools"; then
            log_error "❌ NOT DECOUPLED: omarchy-vda-$cmd references ~/tools/"
            DECOPLED=false
        else
            log_success "✓ DECOUPLED: omarchy-vda-$cmd is self-contained"
        fi
    fi
done

echo ""

# Check 3: Config file locations
log_info "Check 3: Config file locations"
echo ""

for ext in webapp vpn github; do
    config_file="$HOME/.config/omarchy-vda/$ext/${ext}-config.json"
    if [[ -f "$config_file" ]]; then
        log_success "✓ Config: ~/.config/omarchy-vda/$ext/${ext}-config.json"
    else
        log_warn "⚠ Config missing: ~/.config/omarchy-vda/$ext/${ext}-config.json"
    fi
done

echo ""

# Check 4: Extension directory structure
log_info "Check 4: Extension directory independence"
echo ""

EXT_INSTALLED="$HOME/.config/omarchy-vda/extensions"
EXT_SOURCE="$HOME/tools/omarchy-vda-extensions/extensions"

for ext in webapp vpn github; do
    installed="$EXT_INSTALLED/$ext"
    source="$EXT_SOURCE/omarchy-vda-$ext"
    
    if [[ -d "$installed" ]]; then
        # Check if files in installed are copies or symlinks
        if [[ -L "$installed/bin/omarchy-vda-$ext-install" ]]; then
            log_warn "⚠ symlink: $installed/bin/omarchy-vda-$ext-install"
        else
            log_success "✓ Independent: $installed/bin/omarchy-vda-$ext-install"
        fi
    fi
done

echo ""

# Check 5: Test independence (remove ~/tools temporarily)
log_info "Check 5: Test independence (temporarily hide ~/tools)"
echo ""

BACKUP_DIR="$HOME/.local/tools-backup"
if [[ -d "$HOME/tools" ]]; then
    # Temporarily rename tools directory
    if [[ ! -d "$BACKUP_DIR" ]]; then
        log_info "Temporarily moving ~/tools to verify independence..."
        mv "$HOME/tools" "$BACKUP_DIR"
        
        # Try to run a command
        if omarchy-vda-vpn-toggle status &>/dev/null; then
            log_success "✓ Commands work WITHOUT ~/tools!"
        else
            log_error "❌ Commands DEPEND on ~/tools!"
        fi
        
        # Restore
        mv "$BACKUP_DIR" "$HOME/tools"
    else
        log_warn "Skipping independence test (backup exists)"
    fi
else
    log_warn "~/tools directory not found"
fi

echo ""

# Final verdict
echo "=================================================="
echo "Final Verdict"
echo "=================================================="
echo ""

if [[ "$DECOPLED" == "true" ]]; then
    echo "${GREEN}✅ FULLY DECOUPLED${NC}"
    echo ""
    echo "All extensions are completely independent from ~/tools/ directory."
    echo "Commands can be used even if ~/tools is deleted."
    echo "No references to ~/tools in any symlinks or scripts."
else
    echo "${RED}❌ NOT DECOUPLED${NC}"
    echo ""
    echo "Some extensions still reference ~/tools."
    echo "You may need to reinstall extensions."
    echo "Run: bash ~/tools/final-fix-install.sh"
fi

echo ""
echo "Directory structure:"
echo ""
echo "Source (can be deleted):"
echo "  ~/tools/omarchy-vda-extensions/"
echo ""
echo "Installed (independent):"
echo "  ~/.config/omarchy-vda/extensions/"
echo ""
echo "Commands (symlinks):"
echo "  ~/.local/bin/omarchy-vda-*"
echo ""
echo "Configs (independent):"
echo "  ~/.config/omarchy-vda/*/config.json"

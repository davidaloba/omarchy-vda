#!/bin/bash
# Clean up .bashrc - remove duplicates and old paths
set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }

BACKUP_FILE="$HOME/.bashrc.backup.$(date +%s)"
BASHRC="$HOME/.bashrc"

log_info "Backing up .bashrc to: $BACKUP_FILE"
cp "$BASHRC" "$BACKUP_FILE"

# Create a temporary cleaned version
TEMP_FILE=$(mktemp)

# Process line by line
# We'll:
# 1. Skip duplicate alias definitions (lines 722-726)
# 2. Fix hardcoded paths (line 652)
# 3. Fix PATH exports (lines 652 and 742)
# 4. Skip original AI agent aliases (lines 694-696) - we'll add new ones at end
# 5. Skip old PATH line at 742 if we add better one

skip_until_line=0
in_aliases_section=false

while IFS= read -r line; do
    line_num=$((skip_until_line + 1))

    # Skip lines 722-726 (duplicate aliases)
    if [[ $line_num -ge 722 ]] && [[ $line_num -le 726 ]]; then
        continue
    fi

    # Fix line 652 - hardcoded path
    if [[ $line_num -eq 652 ]]; then
        # Replace hardcoded path with $HOME
        echo "export PATH=\"$HOME/.opencode/bin:\$PATH\"" >> "$TEMP_FILE"
        continue
    fi

    # Skip line 742 (old PATH export) - we'll add better one at end
    if [[ $line_num -eq 742 ]]; then
        continue
    fi

    # Skip original AI agent aliases (lines 694-696)
    # We'll add omarchy-vda versions at the end
    if [[ $line_num -ge 694 ]] && [[ $line_num -le 696 ]]; then
        continue
    fi

    # Write all other lines
    echo "$line" >> "$TEMP_FILE"

done < "$BASHRC"

# Add cleaned up sections at the end
cat >> "$TEMP_FILE" <<'EOF'

#######################################################
# OMARCHY-VDA EXTENSIONS (Cleaned up)
#######################################################

# Add to PATH if not already there
if [[ -d "$HOME/.local/bin" ]] && ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
    export PATH="$HOME/.local/bin:\$PATH"
fi

# Opencode
if [[ -d "$HOME/.opencode/bin" ]] && ! echo "$PATH" | grep -q "$HOME/.opencode/bin"; then
    export PATH="$HOME/.opencode/bin:\$PATH"
fi

# Extension management (convenience aliases)
alias ovl='omarchy-vda list'
alias ovi='omarchy-vda install'
alias ovu='omarchy-vda uninstall'
alias ovup='omarchy-vda update-all'

EOF

# Replace original file
log_info "Replacing .bashrc with cleaned version..."
mv "$TEMP_FILE" "$BASHRC"

log_success "Cleanup complete!"
log_info "Backup saved to: $BACKUP_FILE"
log_info "Reload your shell with: source ~/.bashrc"
echo ""
echo "Changes made:"
echo "  ✓ Removed duplicate aliases (lines 722-726)"
echo "  ✓ Fixed hardcoded path (line 652)"
echo "  ✓ Fixed duplicate PATH exports"
echo "  ✓ Added omarchy-vda convenience aliases"
echo ""
echo "New convenience aliases:"
echo "  ovl    - omarchy-vda list"
echo "  ovi    - omarchy-vda install"
echo "  ovu    - omarchy-vda uninstall"
echo "  ovup   - omarchy-vda update-all"

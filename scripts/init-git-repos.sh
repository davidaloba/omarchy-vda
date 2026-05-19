#!/bin/bash
# Initialize git repositories for all omarchy-vda extensions
# This script will set up git for each extension and provide instructions

set -e

readonly EXTENSIONS_DIR="$HOME/tools/omarchy-vda-extensions/extensions"
readonly GITHUB_USER="davidaloba"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }

# Function to initialize git for a single extension
init_git() {
    local ext_name="$1"
    local ext_path="$EXTENSIONS_DIR/omarchy-vda-$ext_name"

    if [[ ! -d "$ext_path" ]]; then
        log_warn "Extension not found: $ext_name"
        return
    fi

    cd "$ext_path"

    # Check if already initialized
    if [[ -d ".git" ]]; then
        log_warn "Git already initialized for $ext_name"
        return
    fi

    log_info "Initializing git for: $ext_name"

    # Initialize git
    git init
    git add .

    # Initial commit
    git commit -m "Initial commit: Omarchy-VDA $ext_name extension

Features:
- Modular extension structure
- Follows omarchy-vda naming convention
- Compatible with omarchy-vda-manager
"

    log_success "Git initialized for: $ext_name"

    # Add remote
    local repo_name="omarchy-vda-$ext_name"
    local repo_url="git@github.com:${GITHUB_USER}/${repo_name}.git"

    echo "To push to GitHub, run:"
    echo "  cd $ext_path"
    echo "  git remote add origin $repo_url"
    echo "  git branch -M main"
    echo "  git push -u origin main"
    echo ""
}

# Initialize git for each extension
log_info "Initializing git repositories for all extensions..."
echo ""

for ext in webapp vpn github manager; do
    init_git "$ext"
    echo ""
done

log_success "Git initialization complete!"
log_info "Review the commands above and push each extension to GitHub when ready"

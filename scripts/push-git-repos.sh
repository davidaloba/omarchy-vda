#!/bin/bash
# Push all extensions to GitHub
# This will push each extension to its GitHub repository

set -e

readonly EXTENSIONS_DIR="$HOME/tools/omarchy-vda-extensions/extensions"
readonly GITHUB_USER="davidaloba"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}✓${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }

# Function to push a single extension
push_extension() {
    local ext_name="$1"
    local ext_path="$EXTENSIONS_DIR/omarchy-vda-$ext_name"

    if [[ ! -d "$ext_path" ]]; then
        log_error "Extension not found: $ext_name"
        return
    fi

    cd "$ext_path"

    if [[ ! -d ".git" ]]; then
        log_error "Git not initialized for $ext_name. Run init-git-repos.sh first."
        return
    fi

    local repo_name="omarchy-vda-$ext_name"
    local repo_url="git@github.com:${GITHUB_USER}/${repo_name}.git"

    # Check if remote exists
    if ! git remote get-url origin &>/dev/null 2>&1; then
        log_info "Adding remote for $ext_name..."
        git remote add origin "$repo_url"
    fi

    # Check branch name
    local branch
    branch=$(git rev-parse --abbrev-ref HEAD)
    if [[ "$branch" != "main" ]]; then
        log_info "Renaming branch to main for $ext_name..."
        git branch -M main
    fi

    # Push
    log_info "Pushing $ext_name to GitHub..."
    if git push -u origin main 2>&1; then
        log_success "Pushed: $ext_name"
    else
        log_error "Failed to push: $ext_name"
        log_info "Repository may need to be created on GitHub first:"
        log_info "  https://github.com/new?name=$repo_name&visibility=public"
    fi
}

# Push all extensions
log_info "Pushing all extensions to GitHub..."
echo ""

for ext in webapp vpn github; do
    push_extension "$ext"
    echo ""
done

log_success "All extensions processed!"
log_info "Check for errors above and create missing repositories on GitHub if needed"

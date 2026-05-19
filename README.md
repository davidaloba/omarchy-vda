# Omarchy-VDA Extension System

**Version:** 1.0.0 (Self-Contained Installation Method)

A modular extension system for Omarchy Linux distribution. Install tools, utilities, and integrations with a single command - completely self-contained with no external dependencies.

---

## Table of Contents

- [Overview](#overview)
- [What's Included](#whats-included)
- [Installation](#installation)
- [Architecture](#architecture)
- [Usage](#usage)
- [Extensions](#extensions)
- [Directory Structure](#directory-structure)
- [Configuration](#configuration)
- [Troubleshooting](#troubleshooting)
- [Uninstallation](#uninstallation)
- [Development](#development)
- [Changelog](#changelog)

---

## Overview

Omarchy-VDA is a decentralized extension system where each tool/utility is a standalone extension that can be installed, updated, and uninstalled independently.

### Key Features

- ✅ **Self-Contained** - No `~/tools` dependency required
- ✅ **Modular** - Install only what you need
- ✅ **Decoupled** - Extensions work independently after installation
- ✅ **Version-Controlled** - Each extension is a separate git repository
- ✅ **Symlink-Free Operation** - Scripts follow real paths, not symlinks
- ✅ **CLI-Based** - Simple command-line management

### Design Philosophy

- **Separation of Concerns**: Manager handles orchestration, extensions provide functionality
- **Minimal Dependencies**: Only requires `git`, `jq`, and `bash`
- **Portable**: Can be distributed as a single tarball
- **Clean Uninstall**: Complete removal without system leftovers

---

## What's Included

### Core Components

| Component | Description | Size |
|-----------|-------------|--------|
| **Manager** | Central CLI for managing extensions | ~48KB |
| **WebApp Extension** | Isolated Chromium profiles for web apps | ~50KB |
| **VPN Extension** | WireGuard VPN toggle utility | ~30KB |
| **GitHub Extension** | GitHub repository management | ~40KB |
| **Total Package** | Complete system with all extensions | ~28KB (compressed) |

---

## Installation

### Requirements

- **Operating System**: Linux (Arch-based recommended for Omarchy)
- **Bash**: 4.0+
- **Dependencies**:
  - `git` - For cloning extensions
  - `jq` - For JSON parsing
  - `bash` - For running scripts

Install dependencies on Arch:
```bash
sudo pacman -S git jq bash
```

### Quick Installation

```bash
# Extract the archive
tar -xzf omarchy-vda-v1.0.0.tar.gz

# Change to extracted directory
cd omarchy-vda-v1.0.0

# Run the installer (no sudo required!)
bash install.sh

# Reload your shell
source ~/.bashrc

# Verify installation
omarchy-vda list
```

### What Gets Installed

| Component | Location | Description |
|-----------|----------|-------------|
| **Manager** | `~/.config/omarchy-vda/manager/` | CLI manager binary |
| **Extensions** | `~/.config/omarchy-vda/extensions/` | Installed extensions |
| **Commands** | `~/.local/bin/omarchy-vda*` | Symlinked CLI commands |
| **Registry** | `~/.config/omarchy-vda/extensions.json` | Extension registry |
| **State** | `~/.local/state/omarchy-vda/` | State and cache data |

### No External Dependencies

**Important**: This installation method does **NOT** require the `~/tools` directory.

- ✅ Manager installed to `~/.config/omarchy-vda/manager/`
- ✅ Extensions installed directly from tarball
- ✅ Can delete extracted tarball after installation
- ✅ Can delete `~/tools/` directory without breaking system

### Post-Installation Steps

#### 1. Reload Shell

```bash
source ~/.bashrc
# OR start new terminal session
```

#### 2. Verify Installation

```bash
# Check manager
omarchy-vda --help

# List all extensions
omarchy-vda list

# Should show:
# Available Extensions:
#   webapp (1.0.0) - Isolated Chromium profiles for web apps
#   vpn (1.0.0) - WireGuard VPN toggle utility
#   github (1.0.0) - GitHub repository management
#
# Installed Extensions:
#   webapp (1.0.0)
#   vpn (1.0.0)
#   github (1.0.0)
```

#### 3. Test Extensions

```bash
# Test VPN
omarchy-vda-vpn-toggle status

# Test WebApp
omarchy-vda-webapp-launch --help

# Test GitHub
omarchy-vda-github-list --help
```

---

## Architecture

### Installation Flow

```
omarchy-vda-v1.0.0.tar.gz
           ↓ Extract
    omarchy-vda-v1.0.0/
           ↓ bash install.sh
    ┌──────────────┴───────────────────┐
    ↓                              ↓
Manager → ~/.config/           Extensions → ~/.config/
omarchy-vda/manager/            omarchy-vda/extensions/
    ↓                                    ↓
Symlink to                       Run install.sh
~/.local/bin/                         for each extension
omarchy-vda                              ↓
                        Symlink commands
                        ~/.local/bin/omarchy-vda-*
```

### Path Resolution

All scripts use `readlink -f` to resolve symlinks to their real paths:

```bash
# Follows symlinks to get real script location
REAL_SCRIPT="$(readlink -f "${BASH_SOURCE[0]}")"
SCRIPT_DIR="$(cd "$(dirname "$REAL_SCRIPT")" && pwd)"
```

This ensures:
- ✅ Scripts find resources in installed location
- ✅ Scripts work with symlinks in PATH
- ✅ No broken references when source is deleted

### Directory Independence

| Directory | Purpose | Dependencies |
|-----------|----------|--------------|
| `~/.config/omarchy-vda/` | Installation | None (self-contained) |
| `~/.local/bin/` | Commands | Points to config |
| `~/.local/state/omarchy-vda/` | Cache/state | Points to config |
| `~/tools/` | Source code | **Not required** |

---

## Usage

### Manager Commands

#### List Extensions

```bash
omarchy-vda list
```

Shows available and installed extensions with versions.

#### Install an Extension

```bash
omarchy-vda install <name>
```

Example:
```bash
omarchy-vda install webapp
```

#### Install with Keybindings

```bash
omarchy-vda install webapp --add-bindings
```

Automatically adds extension keybindings to Hyprland config.

#### Install from Custom URL

```bash
omarchy-vda install mytool --from-url https://github.com/user/mytool.git
```

#### Uninstall an Extension

```bash
omarchy-vda uninstall <name>
```

Example:
```bash
omarchy-vda uninstall vpn
```

#### Uninstall and Remove Configs

```bash
omarchy-vda uninstall vpn --purge
```

Removes extension and all associated configuration files.

#### Update an Extension

```bash
omarchy-vda update <name>
```

#### Update All Extensions

```bash
omarchy-vda update-all
```

#### Show Extension Info

```bash
omarchy-vda info <name>
```

#### Search Extensions

```bash
omarchy-vda search <query>
```

#### Create New Extension

```bash
omarchy-vda create <name>
```

Creates a new extension template in `~/.config/omarchy-vda/extensions/`.

#### Validate Extension

```bash
omarchy-vda validate .
```

Validates extension structure in current directory.

#### Show Help

```bash
omarchy-vda help
```

---

## Extensions

### 1. WebApp Extension (`omarchy-vda-webapp`)

**Purpose**: Create isolated Chromium profiles for web apps with custom protocol handlers.

**Commands**:
- `omarchy-vda-webapp-install` - Install new web app
- `omarchy-vda-webapp-launch` - Launch a web app
- `omarchy-vda-webapp-handler-*` - Custom protocol handlers (hey, zoom)

**Usage**:
```bash
# Install a web app
omarchy-vda-webapp-install whatsapp https://web.whatsapp.com

# Launch it
omarchy-vda-webapp-launch whatsapp

# List installed apps
omarchy-vda-webapp-install --list
```

**Configuration**: `~/.config/omarchy-vda/webapp/webapp-config.json`

**Features**:
- Isolated Chromium profiles (separate cookies, history, cache)
- Custom protocol handlers (e.g., hey://, zoom://)
- Desktop file generation
- Icon support

**PWA Profiles Created in**: `~/.app-hey-com/`, `~/.app-zoom-us/`, etc.

---

### 2. VPN Extension (`omarchy-vda-vpn`)

**Purpose**: WireGuard VPN toggle utility with multiple config support.

**Commands**:
- `omarchy-vda-vpn-toggle` - Toggle VPN on/off

**Usage**:
```bash
# Check status
omarchy-vda-vpn-toggle status

# Toggle VPN
omarchy-vda-vpn-toggle

# Use specific config
omarchy-vda-vpn-toggle mywork
```

**Configuration**: WireGuard configs in `~/.config/wireguard/*.conf`

**Features**:
- Multiple profile support
- Status checking
- Automatic config detection
- Systemd integration possible

---

### 3. GitHub Extension (`omarchy-vda-github`)

**Purpose**: Advanced GitHub repository management using GitHub CLI.

**Commands**:
- `omarchy-vda-github-list` - List repositories

**Usage**:
```bash
# List owned repos
omarchy-vda-github-list

# List starred repos
omarchy-vda-github-list -s

# Output to file
omarchy-vda-github-list -o > repos.txt

# Show help
omarchy-vda-github-list --help
```

**Requirements**: `gh` CLI tool installed and authenticated

**Features**:
- Multiple listing options
- Output formatting
- Sorting capabilities

---

## Directory Structure

### Installation Structure

```
~/.config/omarchy-vda/
├── extensions/              # Installed extensions
│   ├── webapp/
│   │   ├── bin/
│   │   │   ├── omarchy-vda-webapp-install
│   │   │   ├── omarchy-vda-webapp-launch
│   │   │   └── omarchy-vda-webapp-handler-*
│   │   ├── hyprland/
│   │   │   └── bindings.conf
│   │   ├── install.sh
│   │   ├── uninstall.sh
│   │   ├── extension.json
│   │   └── rules/
│   ├── vpn/
│   │   ├── bin/
│   │   │   └── omarchy-vda-vpn-toggle
│   │   ├── hyprland/
│   │   │   └── bindings.conf
│   │   ├── install.sh
│   │   ├── uninstall.sh
│   │   └── extension.json
│   └── github/
│       ├── bin/
│       │   └── omarchy-vda-github-list
│       ├── hyprland/
│       │   └── bindings.conf
│       ├── install.sh
│       ├── uninstall.sh
│       └── extension.json
│
├── manager/               # Manager CLI
│   ├── bin/
│   │   └── omarchy-vda
│   └── README.md
│
├── extensions.json        # Registry of installed extensions
└── webapp/
    └── webapp-config.json    # Webapp-specific config

~/.local/bin/                # Command symlinks
├── omarchy-vda           → ~/.config/omarchy-vda/manager/bin/omarchy-vda
├── omarchy-vda-webapp-install
├── omarchy-vda-webapp-launch
├── omarchy-vda-webapp-handler-mail
├── omarchy-vda-webapp-handler-zoom
├── omarchy-vda-vpn-toggle
└── omarchy-vda-github-list

~/.local/state/omarchy-vda/  # State and cache
```

### Source Structure (Reference Only)

```
~/tools/omarchy-vda/          # Source directory (symlinked to SSDrive)
├── install.sh               # Master installer
├── README.md               # This file
├── manager/                # Manager source
├── extensions/             # Extension sources
│   ├── extensions.json    # Available extensions registry
│   └── extensions/
│       ├── omarchy-vda-webapp/
│       ├── omarchy-vda-vpn/
│       └── omarchy-vda-github/
└── omarchy-vda-v1.0.0.tar.gz  # Release package
```

**Note**: The source directory is for reference only. The actual installation is completely independent.

---

## Configuration

### Extension Configuration

Each extension stores its configuration in:
```
~/.config/omarchy-vda/<extension-name>/
```

| Extension | Config File | Description |
|-----------|-------------|-------------|
| webapp | `webapp-config.json` | App registry, browser, paths |
| vpn | Uses system WireGuard configs | Located in `~/.config/wireguard/` |
| github | Uses gh CLI config | Located in `~/.config/gh/` |

### Keybindings

Extensions can provide Hyprland keybindings in `hyprland/bindings.conf`. Use `--add-bindings` flag when installing:

```bash
omarchy-vda install webapp --add-bindings
```

This adds keybindings to `~/.config/hypr/bindings.conf`.

**Default Keybindings** (added by installer):
- `SUPER + SHIFT + W` - WhatsApp Web
- `SUPER + SHIFT + G` - Gmail
- `SUPER + SHIFT + Z` - Zoom
- `SUPER + V` - Toggle VPN
- `SUPER + SHIFT + G` - GitHub List

Apply keybindings:
```bash
hyprctl reload
# OR restart Hyprland
```

---

## Troubleshooting

### Command Not Found

**Problem**: `omarchy-vda` or extension commands not found.

**Solution**:
```bash
# Add to PATH
export PATH="$HOME/.local/bin:$PATH"

# Or reload shell
source ~/.bashrc
```

### Extension Won't Install

**Problem**: Installation fails with "Missing dependencies".

**Solution**:
```bash
# Install missing packages
sudo pacman -S git jq

# For specific extension, check extension.json:
omarchy-vda info webapp
```

### Symlink Issues

**Problem**: Scripts looking for resources in wrong directory.

**Solution**: This is fixed in v1.0.0 - all scripts use `readlink -f` to resolve symlinks.

Verify:
```bash
# Check manager resolves correctly
readlink -f ~/.local/bin/omarchy-vda

# Should show: ~/.config/omarchy-vda/manager/bin/omarchy-vda
```

### Manager Can't Find Extensions

**Problem**: `omarchy-vda list` shows "Installed Extensions: None".

**Solution**:
```bash
# Check extensions.json exists
cat ~/.config/omarchy-vda/extensions.json

# Check extensions directory
ls ~/.config/omarchy-vda/extensions/

# Should show: webapp, vpn, github
```

### Hyprland Keybindings Not Working

**Problem**: Keybindings don't work.

**Solution**:
```bash
# Check if bindings were added
grep "omarchy-vda" ~/.config/hypr/bindings.conf

# If not found, re-add:
omarchy-vda install webapp --add-bindings

# Reload Hyprland
hyprctl reload
```

### Reinstall Everything

**Problem**: System is broken, need fresh install.

**Solution**:
```bash
# Uninstall all extensions
for ext in webapp vpn github; do
    omarchy-vda uninstall "$ext" --purge
done

# Remove manager
rm -f ~/.local/bin/omarchy-vda
rm -rf ~/.config/omarchy-vda/

# Reinstall from package
cd ~/tools/omarchy-vda
tar -xzf omarchy-vda-v1.0.0.tar.gz
cd omarchy-vda-v1.0.0
bash install.sh
```

---

## Uninstallation

### Complete Uninstallation

```bash
# Remove all extension commands
rm -f ~/.local/bin/omarchy-vda-webapp-*
rm -f ~/.local/bin/omarchy-vda-vpn-toggle
rm -f ~/.local/bin/omarchy-vda-github-*

# Remove manager command
rm -f ~/.local/bin/omarchy-vda

# Remove all configuration and data
rm -rf ~/.config/omarchy-vda/
rm -rf ~/.local/state/omarchy-vda/

# Optional: Remove source directory (if desired)
rm -rf ~/tools/omarchy-vda
```

### Partial Uninstallation

Remove specific extensions only:

```bash
# Remove single extension
omarchy-vda uninstall vpn --purge

# Remove extension configs only (keep installation)
rm -rf ~/.config/omarchy-vda/vpn/
```

---

## Development

### Creating a New Extension

```bash
# Create from template
omarchy-vda create mytool

# This creates:
# ~/.config/omarchy-vda/extensions/mytool/
# ├── extension.json
# ├── README.md
# ├── install.sh
# ├── uninstall.sh
# └── bin/mytool-action
```

### Extension Structure

```bash
omarchy-vda-mytool/
├── extension.json          # Extension metadata
├── README.md              # Documentation
├── install.sh             # Installation script
├── uninstall.sh           # Uninstallation script
├── bin/                   # Command binaries
│   ├── omarchy-vda-mytool-action1
│   └── omarchy-vda-mytool-action2
├── hyprland/              # Hyprland keybindings (optional)
│   └── bindings.conf
├── hooks/                 # System hooks (optional)
│   └── hook-script.sh
├── systemd/               # Systemd services (optional)
│   └── service.service
└── config/                # Default configs (optional)
    └── config.json
```

### Extension Metadata (extension.json)

```json
{
  "name": "omarchy-vda-mytool",
  "version": "1.0.0",
  "description": "Description of your extension",
  "author": "Your Name",
  "homepage": "https://github.com/username/omarchy-vda-mytool",
  "license": "MIT",
  "dependencies": {
    "system": ["git", "jq"],
    "optional": ["curl"]
  },
  "provides": {
    "commands": [
      "omarchy-vda-mytool-action"
    ],
    "keybindings": [],
    "hooks": [],
    "desktop_files": false
  },
  "install_path": "~/.config/omarchy-vda/extensions/mytool",
  "config_path": "~/.config/omarchy-vda/mytool"
}
```

### Install Script Template

```bash
#!/bin/bash
# install.sh - Install omarchy-vda-mytool extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/mytool"

echo "📦 Installing omarchy-vda-mytool..."

# Create directories
mkdir -p "$CONFIG_DIR"

# Create default config
if [[ ! -f "$CONFIG_DIR/config.json" ]]; then
    cat > "$CONFIG_DIR/config.json" <<'EOF'
{
  "version": "1.0.0",
  "option1": "value1",
  "option2": "value2"
}
EOF
fi

echo "✓ Installation complete"
echo "  Config: $CONFIG_DIR/config.json"
```

### Uninstall Script Template

```bash
#!/bin/bash
# uninstall.sh - Uninstall omarchy-vda-mytool extension
set -euo pipefail

readonly CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy-vda/mytool"

echo "🗑️  Uninstalling omarchy-vda-mytool..."

# Remove config (if purge flag is set)
if [[ "${1:-}" == "--purge" ]]; then
    rm -rf "$CONFIG_DIR"
    echo "✓ Config removed"
fi

echo "✓ Uninstallation complete"
```

### Validating an Extension

```bash
# In extension directory
omarchy-vda validate .

# Checks for:
# - extension.json (valid JSON)
# - install.sh
# - uninstall.sh
```

---

## Changelog

### v1.0.0 (2026-02-10)

**Major Changes**:
- ✅ Complete reorganization of source structure
- ✅ Eliminated `~/tools` dependency (fully self-contained)
- ✅ Fixed path resolution using `readlink -f`
- ✅ Manager installed to `~/.config/omarchy-vda/manager/`
- ✅ Extensions installed directly from tarball
- ✅ All commands work independently after installation
- ✅ No broken symlinks or path references

**Bug Fixes**:
- Fixed: Scripts not finding resources when symlinked
- Fixed: Manager looking for extensions in `~/tools/`
- Fixed: Hardcoded paths breaking when `~/tools` is deleted

**Improvements**:
- Consolidated manager and extensions into single structure
- Improved path resolution for all extension scripts
- Added comprehensive documentation
- Better error handling and logging

### v0.x (Previous)

Initial development iterations with various architecture attempts.

---

## License

MIT License - See individual extension LICENSE files for details.

## Support

- **Documentation**: This README and individual extension READMEs
- **Help Command**: `omarchy-vda help`
- **Issues**: Report on GitHub

---

**Created**: 2026-02-10
**Version**: 1.0.0
**Author**: David Aloba

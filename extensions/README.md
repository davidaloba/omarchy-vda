# Omarchy-VDA Extensions

A modular extension system for Omarchy Linux distribution.

## Overview

Omarchy-VDA extensions are user-created tools and utilities that integrate with the Omarchy desktop environment. Each extension is:

- ✅ **Modular**: Can be installed/uninstalled independently
- ✅ **Version-controlled**: Separate git repositories
- ✅ **Portable**: Works across different machines
- ✅ **Integrated**: Follows `omarchy-vda-*` naming convention

## Quick Start

```bash
# Install the manager
cd ~/tools/omarchy-vda-manager
./install.sh

# List available extensions
omarchy-vda list

# Install an extension
omarchy-vda install webapp

# Uninstall an extension
omarchy-vda uninstall webapp --purge

# Update all extensions
omarchy-vda update-all
```

## Directory Structure

```
~/tools/
├── omarchy-vda-extensions/       # Extension registry and storage
│   ├── extensions.json          # Registry of available extensions
│   ├── extensions/              # Installed extensions
│   │   ├── omarchy-vda-webapp/
│   │   └── omarchy-vda-vpn/
│   └── templates/               # Extension templates
│
├── omarchy-vda-manager/         # Central management tool
│   └── bin/omarchy-vda
│
└── legacy/                      # Original tools (backup)
```

## Creating a New Extension

```bash
# Create from template
omarchy-vda create mytool

# This creates:
# ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-mytool/
# ├── extension.json
# ├── README.md
# ├── install.sh
# ├── uninstall.sh
# └── bin/omarchy-vda-mytool-*
```

## Extension Naming Convention

- **Prefix**: `omarchy-vda-`
- **Category**: `webapp`, `vpn`, `github`, etc.
- **Commands**: `omarchy-vda-<category>-<action>`

Example:
- `omarchy-vda-webapp-install`
- `omarchy-vda-vpn-toggle`

## Available Extensions

| Extension | Description | Commands |
|-----------|-------------|----------|
| `webapp` | Isolated Chromium profiles for web apps | `omarchy-vda-webapp-install`, `omarchy-vda-webapp-launch` |
| `vpn` | WireGuard VPN toggle utility | `omarchy-vda-vpn-toggle` |
| `github` | GitHub repository management | `omarchy-vda-github-clone` |

## Integration Points

### Hyprland Keybindings

Extensions can provide suggested keybindings in `hyprland/bindings.conf`:

```bash
# These are automatically added when --add-bindings flag is used
bindd = SUPER SHIFT, W, WhatsApp Web, exec, omarchy-vda-webapp-launch whatsapp
```

### Omarchy Hooks

Extensions can integrate with Omarchy's hook system:

```bash
# Placed in hooks/ directory of the extension
# Will be installed to ~/.config/omarchy/hooks/
hooks/
├── theme-set
└── post-update
```

### Desktop Files

Web apps create `.desktop` files for app launcher integration.

## Configuration

Each extension stores its configuration in:

```
~/.config/omarchy-vda/<extension-name>/
├── config.json
└── data/
```

## Contributing

To create a new extension:

1. Run `omarchy-vda create <name>`
2. Implement your extension in `bin/`
3. Update `extension.json` metadata
4. Write documentation in `README.md`
5. Test with `omarchy-vda validate .`
6. Push to GitHub and add to `extensions.json`

## License

Each extension has its own license. The manager tool is MIT licensed.

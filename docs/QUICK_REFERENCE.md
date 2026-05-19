# Omarchy-VDA v1.0.0 - Quick Reference

## Package Location
```
/home/davidaloba/tools/omarchy-vda-v1.0.0.tar.gz
```

## Installation

```bash
# 1. Extract the archive
cd ~/tools
tar -xzf omarchy-vda-v1.0.0.tar.gz

# 2. Change to extracted directory
cd omarchy-vda-v1.0.0

# 3. Run installer (no sudo required!)
bash install.sh

# 4. Reload your shell
source ~/.bashrc

# 5. Verify installation
omarchy-vda list
```

## What Gets Installed

```
~/.config/omarchy-vda/        # Extension configs and state
~/.local/bin/omarchy-vda*     # All CLI commands (symlinks)
~/tools/omarchy-vda-manager/  # Manager source
~/tools/omarchy-vda-extensions/ # Extension sources
```

## Quick Commands

```bash
# List extensions
omarchy-vda list

# Install/reinstall extension
omarchy-vda install webapp

# Update all extensions
omarchy-vda update-all

# Uninstall extension
omarchy-vda uninstall webapp --purge
```

## Extension Commands

| Extension | Commands |
|-----------|----------|
| WebApp | `omarchy-vda-webapp-install`, `omarchy-vda-webapp-launch` |
| VPN | `omarchy-vda-vpn-toggle` |
| GitHub | `omarchy-vda-github-list` |

## Keybindings (Hyprland)

- `SUPER + SHIFT + W` - WhatsApp Web
- `SUPER + SHIFT + G` - Gmail
- `SUPER + SHIFT + Z` - Zoom
- `SUPER + V` - Toggle VPN

## Troubleshooting

### Commands not found?
```bash
source ~/.bashrc
```

### Keybindings not working?
```bash
hyprctl reload
```

### Reinstall everything?
```bash
cd ~/tools/omarchy-vda-v1.0.0
bash install.sh
```

## Distribution

To share this package:
1. Copy `omarchy-vda-v1.0.0.tar.gz` (28KB)
2. Share with recipient
3. They follow installation steps above

## Support

- Help: `omarchy-vda help`
- Docs: `~/tools/omarchy-vda-manager/README.md`
- Main README: `~/tools/omarchy-vda-v1.0.0/README.md`

---

Created: 2026-02-10
Version: 1.0.0

# Quick Start Guide

Get started with Omarchy-VDA extensions in **3 steps** - no ~/tools references needed after setup!

## Installation

### Step 1: Install the Manager (One-time)

```bash
cd ~/tools/omarchy-vda-manager
./install.sh
```

This will:
- Symlink `omarchy-vda` to `~/.local/bin/`
- Create extension directories
- Add `~/.local/bin` to your PATH if not already

### Step 2: Install Extensions

```bash
# Install webapp extension with keybindings
omarchy-vda install webapp --add-bindings

# Install VPN extension
omarchy-vda install vpn --add-bindings

# Install GitHub extension
omarchy-vda install github
```

### Step 3: Reload Hyprland (if you installed with --add-bindings)

```bash
hyprctl reload
```

**That's it!** No more `~/tools/` references needed for daily use.

---

## Quick Examples

### Web App

```bash
# Install a new web app
omarchy-vda-webapp-install "My App" "https://example.com" "https://icon.png"

# Launch a web app
omarchy-vda-webapp-launch "https://github.com/"

# Use keyboard shortcut: SUPER + SHIFT + G (for GitHub)
```

### VPN

```bash
# Toggle VPN
omarchy-vda-vpn-toggle

# Check status
omarchy-vda-vpn-toggle status

# Connect specific config
omarchy-vda-vpn-toggle houston up
```

### GitHub

```bash
# List all repositories
omarchy-vda-github-list

# List only owned repos
omarchy-vda-github-list -o

# Clone owned repos
omarchy-vda-github-list -o | xargs -I {} gh repo clone {}
```

---

## Keyboard Shortcuts

After installing with `--add-bindings`:

| Shortcut | Action |
|----------|--------|
| `SUPER SHIFT W` | WhatsApp |
| `SUPER SHIFT X` | X |
| `SUPER SHIFT ALT X` | X Compose |
| `SUPER SHIFT ALT G` | GitHub |
| `SUPER SHIFT ALT Z` | Zoom |
| `SUPER SHIFT M` | Vivaldi Mail |
| `SUPER SHIFT ALT A` | Grok |
| `SUPER SHIFT ALT C` | ChatGPT |
| `SUPER SHIFT ALT F` | FAST |
| `SUPER CTRL D` | Figma |
| `SUPER ALT V` | VPN Toggle |

---

## Management Commands

All these work from anywhere (no ~/tools needed):

```bash
# List all extensions
omarchy-vda list

# Update all extensions
omarchy-vda update-all

# Uninstall an extension
omarchy-vda uninstall webapp --purge

# Create a new extension
omarchy-vda create mytool

# Validate an extension
omarchy-vda validate .
```

---

## Configuration

All configurations are in `~/.config/omarchy-vda/`:

```
~/.config/omarchy-vda/
├── webapp/
│   └── webapp-config.json
├── vpn/
│   └── vpn-config.json
└── github/
    └── github-config.json
```

---

## Troubleshooting

### Command not found?

If you get "command not found" after installing:

```bash
# Refresh your PATH (or restart your shell)
source ~/.bashrc

# Or manually add to current session
export PATH="$HOME/.local/bin:$PATH"
```

### Keybindings not working?

```bash
hyprctl reload
```

### Extension won't install?

Check dependencies in `extension.json` and install manually if needed.

---

## What About the Files in ~/tools?

The `~/tools/omarchy-vda-*` directories contain the **source code** for extensions.

**Daily use:** Never touch these. Just use the installed commands from PATH.

**Development work:** Only reference these if you're modifying or developing extensions.

**Git setup:** If you want to version control or share extensions, see below.

---

## Optional: Git/Version Control Setup

If you want to push extensions to GitHub (for sharing or version control):

```bash
# Initialize git for all extensions
cd ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp
git init
git add .
git commit -m "Initial commit"
git remote add origin git@github.com:davidaloba/omarchy-vda-webapp.git
git branch -M main
git push -u origin main
```

Repeat for other extensions: `omarchy-vda-vpn`, `omarchy-vda-github`.

---

## Getting Help

```bash
omarchy-vda --help
omarchy-vda install --help
omarchy-vda uninstall --help
```

---

## Summary: Daily Workflow

**After initial setup, your daily workflow is:**

```bash
# Install web apps
omarchy-vda-webapp-install "Name" "URL" "Icon"

# Use commands from anywhere
omarchy-vda-webapp-launch "URL"
omarchy-vda-vpn-toggle status
omarchy-vda-github-list -o

# Manage extensions
omarchy-vda list
omarchy-vda update-all
```

**No ~/tools references needed!** 🎉

---

**For more details, see**:
- `~/tools/FINAL_SUMMARY.md` - Full implementation details
- `~/tools/omarchy-vda-manager/README.md` - Manager documentation
- Extension-specific READMEs in `~/tools/omarchy-vda-extensions/extensions/*/README.md`

# Omarchy-VDA Manager

Central management tool for Omarchy-VDA extensions.

## Installation

```bash
cd ~/tools/omarchy-vda-manager
./install.sh
```

This will:
- Create symlink to `~/.local/bin/omarchy-vda`
- Set up extension directories
- Initialize registry

## Usage

```bash
# List all extensions
omarchy-vda list

# Install an extension
omarchy-vda install webapp

# Install with keybindings
omarchy-vda install webapp --add-bindings

# Install from custom URL
omarchy-vda install mytool --from-url https://github.com/user/mytool.git

# Uninstall an extension
omarchy-vda uninstall webapp

# Uninstall and remove configs
omarchy-vda uninstall webapp --purge

# Update an extension
omarchy-vda update webapp

# Update all extensions
omarchy-vda update-all

# Show extension info
omarchy-vda info webapp

# Search extensions
omarchy-vda search web

# Create new extension
omarchy-vda create mynewtool

# Validate extension
omarchy-vda validate .
```

## Directory Structure

```
~/.config/omarchy-vda/
├── extensions/           # Installed extensions
│   ├── webapp/
│   └── vpn/
└── extensions.json       # Installed extensions registry

~/tools/omarchy-vda-extensions/
├── extensions/           # Extension source code
│   ├── omarchy-vda-webapp/
│   └── omarchy-vda-vpn/
├── extensions.json       # Available extensions registry
└── templates/            # Extension templates
```

## Architecture

The manager follows a simple architecture:

1. **Registry** (`extensions.json`) - Lists available extensions
2. **Installation** - Clones extension repo, runs `install.sh`, creates symlinks
3. **Uninstallation** - Runs `uninstall.sh`, removes symlinks
4. **Updates** - Git pull and re-run install

## Extension Lifecycle

```mermaid
graph LR
    A[omarchy-vda install] --> B[Clone/Find extension]
    B --> C[Run install.sh]
    C --> D[Create symlinks]
    D --> E[Install hooks]
    E --> F[Register in JSON]
    F --> G[✅ Installed]
```

## Keybindings

Extensions can provide suggested keybindings in `hyprland/bindings.conf`. Use `--add-bindings` to automatically append them to your Hyprland config.

## Development

To create a new extension:

```bash
omarchy-vda create mytool
cd ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-mytool
# Edit files...
omarchy-vda validate .
git init && git add . && git commit -m "Initial commit"
```

## Troubleshooting

### Command not found

Make sure `~/.local/bin` is in your PATH:

```bash
echo $PATH | grep -q "$HOME/.local/bin" || export PATH="$HOME/.local/bin:$PATH"
```

### Extension won't install

Check dependencies in `extension.json` and install them manually if needed.

### Hooks not working

Ensure hooks are executable and properly placed in `~/.config/omarchy/hooks/`.

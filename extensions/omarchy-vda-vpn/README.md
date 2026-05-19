# Omarchy-VDA VPN Extension

WireGuard VPN toggle utility with multiple configuration support.

## Features

- **Toggle VPN**: Quick connect/disconnect with default config
- **Multiple Configs**: Support for multiple WireGuard configurations
- **Status Display**: Shows connection status and interface details
- **Notifications**: Desktop notifications for status changes

## Installation

```bash
omarchy-vda install vpn --add-bindings
```

## Usage

### Interactive TUI Menu (default behavior)

```bash
omarchy-vda-vpn-toggle
```

This displays an interactive menu showing all WireGuard configs with their current status:
- 🟢 Active configs
- 🔴 Inactive configs

You can then:
- Select a VPN config to connect/disconnect
- View detailed status
- Exit

### Basic Toggle (legacy, direct toggle without menu)

```bash
omarchy-vda-vpn-toggle
```

Note: When called via `omarchy-launch-tui`, the script defaults to showing the interactive menu instead of direct toggle behavior.

### Connect/Disconnect Specific Config (direct commands, bypassing menu)

```bash
# Connect to specific config
omarchy-vda-vpn-toggle houston up

# Disconnect specific config
omarchy-vda-vpn-toggle houston down
```

### Show Status (direct command, bypassing menu)

```bash
# Status of default config (houston)
omarchy-vda-vpn-toggle status

# Status of specific config
omarchy-vda-vpn-toggle work status
```

## Configuration Files

WireGuard configurations are expected in `~/.config/wireguard/`:

```
~/.config/wireguard/
├── houston.conf     # Default config
├── work.conf        # Work VPN
└── personal.conf    # Personal VPN
```

## Keybinding

After installation with `--add-bindings`, you can access VPN menu with:

- `SUPER ALT + V` → Show VPN menu with status and actions

## Examples

```bash
# Show interactive menu with all configs and status
omarchy-vda-vpn-toggle

# Toggle VPN (legacy behavior - connects if disconnected, disconnects if connected)
omarchy-vda-vpn-toggle

# Connect to work VPN (direct command, bypasses menu)
omarchy-vda-vpn-toggle work up

# Disconnect from work VPN (direct command, bypasses menu)
omarchy-vda-vpn-toggle work down

# Check status of personal VPN (direct command, bypasses menu)
omarchy-vda-vpn-toggle personal status
```

## Integration with Omarchy

The VPN tool has a built-in TUI menu and integrates with `omarchy-launch-tui` for terminal-based usage:

```bash
# Launch interactive menu in TUI (via Hyprland binding)
omarchy-launch-tui omarchy-vda-vpn-toggle
```

When launched this way (with no arguments), the VPN tool displays an interactive gum-based menu showing:
- All available WireGuard configs
- Current status of each config (Active/Inactive)
- Action options (connect/disconnect/show details)

## Troubleshooting

### Permission Denied

You need sudo privileges to manage WireGuard:

```bash
sudo visudo
# Add: yourusername ALL=(ALL) NOPASSWD: /usr/bin/wg-quick
```

### Config Not Found

Make sure your config files exist in `~/.config/wireguard/`:

```bash
ls -la ~/.config/wireguard/
```

### Interface Already Active

If you see "Interface already active", disconnect first:

```bash
omarchy-vda-vpn-toggle down
```

## Systemd Service (Optional)

For auto-connect on boot, create a systemd service:

```bash
sudo systemctl enable wg-quick@houston.service
sudo systemctl start wg-quick@houston.service
```

## Dependencies

- `wireguard-tools`: Core WireGuard utilities
- `networkmanager-wireguard`: Optional, for NetworkManager integration

## Development

The extension structure:

```
omarchy-vda-vpn/
├── bin/
│   └── omarchy-vda-vpn-toggle
├── hyprland/
│   └── bindings.conf
└── config/
    └── vpn-config.json
```

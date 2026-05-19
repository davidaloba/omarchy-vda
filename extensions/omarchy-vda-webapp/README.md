# Omarchy-VDA WebApp Extension

Isolated Chromium profiles for web applications with custom protocol handlers.

## Features

- **Isolated Profiles**: Each web app gets its own Chromium profile
- **Custom Handlers**: Support for `mailto:`, `zoommtg://`, and custom protocols
- **Vivaldi Mail Integration**: Opens mailto: links in Vivaldi's built-in mail client
- **App Launcher Integration**: Creates `.desktop` files for Walker/app launcher
- **Keybindings**: Pre-configured keybindings for popular web apps

## Installation

```bash
omarchy-vda install webapp --add-bindings
```

## Usage

### Install a New Web App

```bash
# Interactive mode
omarchy-vda-webapp-install

# Non-interactive mode
omarchy-vda-webapp-install "GitHub" "https://github.com/" "https://icon-url.png"
```

### Launch a Web App

```bash
omarchy-vda-webapp-launch "https://web.whatsapp.com/"
```

### Custom Handlers

```bash
# Vivaldi Mail (mailto: handler)
omarchy-vda-webapp-handler-mail "mailto:user@example.com"

# Zoom meeting
omarchy-vda-webapp-handler-zoom "zoommtg://example.com/join?confno=123&pwd=abc"
```

## Pre-installed Web Apps

The following web apps come with keybindings:

| Keybinding | App | URL |
|-----------|-----|-----|
| `SUPER SHIFT W` | WhatsApp | https://web.whatsapp.com/ |
| `SUPER SHIFT X` | X | https://x.com/ |
| `SUPER SHIFT ALT X` | X Compose | https://x.com/compose/post |
| `SUPER SHIFT ALT G` | GitHub | https://github.com/ |
| `SUPER SHIFT ALT Z` | Zoom | https://app.zoom.us/wc/home |
| `SUPER SHIFT M` | Vivaldi Mail | vivaldi://mail/ |
| `SUPER SHIFT ALT A` | Grok | https://grok.com |
| `SUPER SHIFT ALT C` | ChatGPT | https://chatgpt.com/ |
| `SUPER SHIFT ALT F` | FAST | https://fast.com/ |
| `SUPER CTRL D` | Figma | https://figma.com/ |

## Profile Structure

Profiles are created in `~/.` with naming convention:
- `https://github.com/` → `~/.github-com`
- `https://web.whatsapp.com/` → `~/.web-whatsapp-com`
- Mail profile → `~/.vivaldi-mail`

## Configuration

Configuration is stored in `~/.config/omarchy-vda/webapp/`:

```json
{
  "default_browser": "chromium",
  "icon_dir": "~/.local/share/applications/icons",
  "desktop_dir": "~/.local/share/applications"
}
```

## Custom Browser

By default, uses Chromium. To use a different browser:

```bash
export OMARCHY_WEBAPP_BROWSER="brave"
omarchy-vda-webapp-launch "https://example.com/"
```

## Icons

Icons are sourced from:
- Local files in `~/.local/share/applications/icons/`
- Remote URLs (auto-downloaded)

Good icon sources:
- https://dashboardicons.com (PNG format)
- https://icons.duckduckgo.com/

## Troubleshooting

### Browser not found

Make sure Chromium or a compatible browser is installed:

```bash
sudo pacman -S chromium
# or
yay -S brave-browser
```

### Profile not isolated

Profiles are created automatically on first launch. Check they exist:

```bash
ls -la ~/.github-com
```

### Keybindings not working

After installation, reload Hyprland:

```bash
hyprctl reload
```

Or manually add bindings from `hyprland/bindings.conf`.

## Development

The extension structure:

```
omarchy-vda-webapp/
├── bin/
│   ├── omarchy-vda-webapp-install    # Install new web apps
│   ├── omarchy-vda-webapp-launch      # Core launcher
│   ├── omarchy-vda-webapp-handler-mail # mailto: handler (Vivaldi)
│   └── omarchy-vda-webapp-handler-zoom # zoommtg:// handler
├── hyprland/
│   └── bindings.conf                 # Suggested keybindings
└── config/
    └── webapp-config.json
```

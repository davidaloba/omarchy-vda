# Omarchy-VDA GitHub Extension

Advanced GitHub repository fetcher using GitHub CLI (gh) with filtering capabilities.

## Features

- Fetch ALL accessible repositories (owned, orgs, collaborators, private/public)
- Filter by ownership, organization, privacy level
- JSON or list output
- Pagination and sorting handled automatically
- Quick clone support with piping

## Installation

```bash
omarchy-vda install github
```

## Prerequisites

Requires GitHub CLI (`gh`) and `jq`:

```bash
# Install gh
sudo pacman -S github-cli

# Authenticate with proper scopes
gh auth login --scopes repo,read:org
```

## Usage

### List All Repositories

```bash
omarchy-vda-github-list                           # ALL repos
omarchy-vda-github-list -o                        # Owned only
omarchy-vda-github-list -n                        # Non-owned (orgs/collab)
omarchy-vda-github-list -g                        # Org repos
omarchy-vda-github-list -c                        # Collaborators only
omarchy-vda-github-list -p                        # Private repos
omarchy-vda-github-list -u                        # Public repos
omarchy-vda-github-list -g -p                     # Private org repos
omarchy-vda-github-list -j                        # JSON output with details
```

### Clone Repositories

```bash
# Clone non-owned repositories
omarchy-vda-github-list -n | xargs -I {} gh repo clone {}

# Clone all private repositories
omarchy-vda-github-list -p | xargs -I {} gh repo clone {}

# Clone specific org repositories
omarchy-vda-github-list -g myorg | xargs -I {} gh repo clone {}
```

### Use with TUI

```bash
# Open with fzf for interactive selection
omarchy-vda-github-list -j | jq -r '.full_name' | fzf | xargs -I {} gh repo view {}
```

## Flags

| Flag | Description |
|------|-------------|
| `-o, --owned` | Owned repos only |
| `-n, --non-owned` | Non-owned (orgs/collab) only |
| `-c, --collaborator` | Collaborators only |
| `-g, --org` | Org member repos only |
| `-p, --private` | Private repos only |
| `-u, --public` | Public repos only |
| `-j, --json` | JSON output (default: full_name list) |
| `-h, --help` | Show help message |

## Examples

### Find private repositories in an org

```bash
omarchy-vda-github-list -g myorg -p
```

### Get JSON details for owned repos

```bash
omarchy-vda-github-list -o -j | jq '.[] | {name, description, private}'
```

### Clone all collaborator repos

```bash
omarchy-vda-github-list -c | xargs -I {} gh repo clone {}
```

### Interactive repo browser

```bash
# Select and clone a repo interactively
REPO=$(omarchy-vda-github-list -j | jq -r '.full_name' | fzf)
gh repo clone "$REPO"
```

## Output Formats

### List Format (default)

```
owner/repo1
owner/repo2
owner/repo3
```

### JSON Format

```json
[
  {
    "full_name": "owner/repo1",
    "owner": "owner",
    "private": false,
    "description": "Repo description",
    "permissions": {...}
  }
]
```

## Configuration

Configuration is stored in `~/.config/omarchy-vda/github/github-config.json`:

```json
{
  "version": "1.0.0",
  "default_ownership": "all",
  "default_format": "list"
}
```

## Integration with Other Tools

### Backup System

Use with your backup system to track repositories:

```bash
omarchy-vda-github-list -o > ~/.config/omarchy-vda/github/my-repos.txt
```

### Neovim Telescope

```lua
-- Add to your Telescope config
vim.keymap.set('n', '<leader>gr', function()
  local handle = io.popen('omarchy-vda-github-list -j | jq -r ".full_name"')
  local repos = {}
  for repo in handle:lines() do
    table.insert(repos, repo)
  end
  handle:close()
  -- Use repos with Telescope
end)
```

### fzf Integration

```bash
# Add to .bashrc
ghrepos() {
  omarchy-vda-github-list -j | jq -r '.full_name' | fzf
}

ghclone() {
  gh repo clone "$(ghrepos)"
}
```

## Troubleshooting

### gh command not found

Install GitHub CLI:

```bash
sudo pacman -S github-cli
```

### Authentication required

Login with proper scopes:

```bash
gh auth login --scopes repo,read:org
```

### jq command not found

Install jq:

```bash
sudo pacman -S jq
```

### No repos returned

Check that `gh` is authenticated and has access to repositories:

```bash
gh auth status
gh repo list
```

## Development

The extension structure:

```
omarchy-vda-github/
├── bin/
│   └── omarchy-vda-github-list
├── config/
│   └── github-config.json
└── README.md
```

## License

MIT

## Credits

Based on the original `gh-repos` CLI tool.

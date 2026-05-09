# Repository Notes for Codex

## Purpose

This repository is a Docker-based Neovim playground/configuration. The actual
Neovim config lives under `dotfiles/.config/nvim` and is bind-mounted into the
container as `/home/nvim/.config/nvim`.

## Environment

- Container image: `ubuntu24-neovim`
- Base image: `ubuntu:24.04`
- Neovim is installed from Ubuntu apt. Current tested version is `0.9.5`.
- `git` is installed in the image because `lazy.nvim` bootstraps plugins from
  GitHub.
- Runtime user is controlled by `.env`:
  - `USER_UID=1000`
  - `USER_GID=1000`

Run Neovim with:

```bash
docker compose run --rm nvim nvim
```

Headless smoke test:

```bash
docker compose run --rm nvim nvim --headless +qa
```

## Git/Ignore Policy

Track:

- `Dockerfile`
- `compose.yaml`
- `.env.example`
- `dotfiles/.config/nvim/**`
- `dotfiles/.config/nvim/lazy-lock.json`
- `.gitkeep` files under Neovim runtime mount directories

Do not track:

- `.env`
- `.agents/`, `.codex/`
- `dotfiles/.local/share/nvim/lazy/`
- `dotfiles/.local/state/nvim/`
- `dotfiles/.cache/nvim/`
- Neovim logs, shada, compiled theme/cache/luac output

The repository was initialized on branch `main`.

## Neovim Layout

Entry point:

- `dotfiles/.config/nvim/init.lua`

Core config:

- `lua/config/options.lua`: basic editor options
- `lua/config/keymaps.lua`: global keymaps and `CloseBuffer`
- `lua/config/lazy.lua`: `lazy.nvim` bootstrap and setup

Plugin specs:

- `lua/plugins/colorscheme.lua`: GitHub theme, using `github_dark_dimmed`
- `lua/plugins/oil.lua`: buffer-like file editing with `oil.nvim`
- `lua/plugins/neo-tree.lua`: VS Code-like file tree sidebar
- `lua/plugins/toggleterm.lua`: embedded terminal
- `lua/plugins/bufferline.lua`: VS Code-like buffer tabs
- `lua/plugins/init.lua`: placeholder for future plugin specs

## Important Keymaps

Leader is space:

```lua
vim.g.mapleader = " "
vim.g.maplocalleader = " "
```

General:

- `Space h`: clear search highlight
- `Ctrl+h/j/k/l`: move between windows
- `Space bd`: safely close current buffer via `CloseBuffer`

File navigation:

- `-`: open parent directory with Oil
- `Space e`: toggle Neo-tree on the left
- `Space E`: reveal current file in Neo-tree

Terminal:

- `Space t`: floating terminal
- `Space th`: horizontal terminal
- `Space tv`: vertical terminal
- `Ctrl+\`: ToggleTerm open mapping
- In terminal mode, `Esc` exits terminal mode

Buffers:

- `Tab`: next buffer
- `Shift+Tab`: previous buffer
- `Space bp`: pin buffer

## Behavioral Notes

- `Ctrl+w` is intentionally left unmapped so native Vim window commands still
  work.
- `CloseBuffer` exists because raw `:bdelete` can close the last buffer and make
  Neovim exit. The safe command creates an empty buffer first when needed and
  refuses to close modified buffers.
- `neo-tree.nvim` and `oil.nvim` are both installed intentionally:
  - Neo-tree is for persistent sidebar navigation.
  - Oil is for quick directory edits and file operations.
- `bufferline.nvim` has a Neo-tree offset labeled `Files`.
- `lazy-lock.json` should be committed for reproducible plugin revisions.

## Maintenance

After changing plugin specs, update plugins with:

```vim
:Lazy sync
```

Then check `dotfiles/.config/nvim/lazy-lock.json`.

Because the container uses bind mounts for Neovim runtime paths, plugin
downloads and cache files persist locally but are ignored by Git.

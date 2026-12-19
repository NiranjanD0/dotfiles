# Dotfiles

Personal Arch Linux + Hyprland + Dux Shell (DMS) dotfiles.

## Included

- **Hyprland** (`hyprland.lua`, `hyprland/`, `dms/`, `hypridle.conf`, `hyprlock.conf`) — Hyprland 0.57+ Lua configuration with custom decorations, window rules, and DMS integration
- **Dux Shell (DMS)** — Bar/island, launcher, clipboard, keybinds cheatsheet, power menu, and Matugen color hooks (`dms/`)
- **Kitty** (`kitty/`) — Terminal config with DMS Matugen theme & tabs
- **Fish** (`fish/`) — Shell configuration
- **Dolphin & KDE/Qt** (`dolphinrc`, `darklyrc`, `kdeglobals`) — Translucent blurred Darkly theme synced with `DankMatugen`
- **Wallpapers** (`wallpaper/`)
- **Legacy** (`quickshell/`, `wlogout/`)

## Setup

1. Clone the repository:

```bash
git clone https://github.com/NiranjanD0/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

2. Link configurations into `$HOME/.config`:

```bash
./links.sh
```

> **Note:** Check `links.sh` before running if you already have existing directories in `~/.config/`.

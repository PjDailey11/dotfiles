# dotfiles

Arch Linux + Hyprland configuration. Each directory holds one tool's config; `install.sh` symlinks it into place.

## Layout

| Directory | Target |
|---|---|
| `bash`, `zsh`, `tmux`, `git`, `npm` | `~/` |
| `btop`, `cava`, `fastfetch`, `fontconfig`, `gh`, `htop`, `hypr`, `kitty`, `lazygit`, `matugen`, `nvim`, `nwg-look`, `qt6ct`, `rtk`, `swaync`, `waybar`, `wlogout`, `xsettingsd` | `~/.config/<dir>` |
| `gtk` | `~/.config/gtk-3.0`, `gtk-4.0`, `gtkrc`, `gtkrc-2.0` |
| `rofi` | `~/.config/rofi/config.rasi`, `~/.local/share/rofi/themes` |
| `scripts` | `~/.local/bin` |
| `misc-config` | `~/.config/mimeapps.list` |
| `keyd` | `/etc/keyd/default.conf` (manual, see below) |

The link table lives at the top of `install.sh`.

## Install

```bash
git clone https://github.com/PjDailey11/dotfiles ~/dotfiles
cd ~/dotfiles
./bootstrap.sh --dry-run   # preview
./bootstrap.sh
```

`bootstrap.sh` installs packages from `packages.lst` and `packages-aur.lst` (via `paru`), then runs `install.sh`. Existing files at a target path are moved to `~/.dotfiles-backup-<timestamp>/`.

After adding or moving files, re-run `./install.sh`.

## Themes

`desktop-theme-switch.sh` (`SUPER+SHIFT+W`) switches waybar, hyprlock, wlogout, rofi, and qt6ct between the `nova`, `mono`, `athena`, and `wallpaper` themes. `theme-from-wallpaper.sh` (`SUPER+SHIFT+G`) regenerates the `wallpaper` theme with matugen. Edit files under `themes/<name>/`, not the `current` pointer links.

## keyd

Caps Lock: tap for Esc, hold for Ctrl. Lives outside `$HOME`, so link it manually:

```bash
sudo ln -sf ~/dotfiles/keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

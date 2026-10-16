# dotfiles

Personal config, managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level
directory is a stow package that mirrors `$HOME` from that point down — `stow <pkg>` symlinks
it into place, `stow -D <pkg>` removes the links.

## Packages

| Package | What |
|---|---|
| `zsh` | `.zshrc`, `.p10k.zsh` (Powerlevel10k) |
| `bash` | `.bashrc`, `.bash_profile` |
| `tmux` | `.tmux.conf` |
| `git` | `.gitconfig` |
| `npm` | `.npmrc` |
| `nvim`, `btop`, `htop`, `cava`, `lazygit`, `rofi`, `fastfetch`, `gh`, `carapace`, `xsettingsd`, `nwg-look`, `qt6ct`, `swaync`, `fontconfig`, `kitty`, `rtk` | `~/.config/<tool>` |
| `gtk` | `~/.config/gtk-3.0`, `gtk-4.0`, `gtkrc`, `gtkrc-2.0` |
| `misc-config` | `~/.config/mimeapps.list` |
| `hypr` | Hyprland (Lua config): `hyprland.lua`, `hyprpaper.conf`, `hypridle.conf`, `hyprsunset.conf`, `hyprlock.conf` (pointer symlink, see below), `themes/{nova,mono,athena,wallpaper}/hyprlock.conf` |
| `wlogout` | `layout.json`, `style.css` (pointer, see below), `themes/{nova,mono,athena,wallpaper}/style.css` |
| `waybar` | config + `themes/{nova,mono,athena,wallpaper}` (nova/mono/athena hand-built; wallpaper is matugen-generated) |
| `matugen` | `config.toml.tpl` + `templates/*` — renders the mono/athena/wallpaper theme slots for hyprlock/wlogout/rofi/qt6ct/waybar. nova is hand-tuned and never regenerated. |
| `scripts` | `~/.local/bin`: `desktop-theme-switch.sh` (swaps all 5 apps' theme at once, `SUPER+SHIFT+W`), `theme-from-wallpaper.sh` (opt-in matugen regen from current wallpaper, `SUPER+SHIFT+G`, never auto-applies), `matugen-render-theme.sh`, `now-playing.sh`, `hyprshot-region`, `set-wallpaper` |
| `keyd` | `default.conf` — **not stowed**, target is `/etc/keyd/default.conf` (root-owned, outside `$HOME`). Caps Lock: tap = Esc, hold = Ctrl. See install note below. |

`hyprlock.conf`, `wlogout/style.css`, `rofi/.local/share/rofi/themes/current.rasi`, and
`qt6ct/.config/qt6ct/colors/current-dark.conf` are **pointer symlinks**, not stowed as
regular files — `desktop-theme-switch.sh` is what retargets them to a `themes/<name>/` slot.
Don't hand-edit the pointer; edit the theme slot it currently points at (or `themes/nova/*`
directly for the hand-tuned baseline).

Not tracked here on purpose: shell/app history, caches, `.ssh`/`.gnupg`/other credential
material, `.oh-my-zsh` (upstream framework, bootstrapped separately below), and a few stale/
unused files left on disk (`hyprland-gui.lua`, `hyprrice/`, `rofi-themes-collection/`).

## Install (fresh machine)

```bash
sudo pacman -S git

# oh-my-zsh first — .zshrc sources $ZSH/oh-my-zsh.sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

git clone <this-repo-url> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh
```

`bootstrap.sh` installs `stow`, native packages from `packages.lst`, AUR packages from
`packages-aur.lst` (via `paru`, installed automatically if missing), backs up anything
already sitting at a path this repo wants to symlink (a stock `.bashrc`, an existing
`~/.config/foo`, etc. — moved into `~/.dotfiles-backup-<timestamp>/`, not deleted), then
stows. Run with `--dry-run` first to see what it *would* do without installing or moving
anything.

For a routine re-stow after editing a tracked file (no new packages, nothing to back up),
`./install.sh` alone is enough — that's what `bootstrap.sh` calls at the end anyway.

## Verify

```bash
readlink -f ~/.zshrc ~/.config/hypr/hyprland.lua ~/.config/waybar/config.jsonc
# each should resolve back into ~/dotfiles/...

hyprctl reload      # config loads clean, wallpaper appears
rofi -show drun      # nova theme applied
git -C ~/dotfiles status   # clean
```

`keyd`'s config lives at `/etc/keyd/default.conf`, outside stow's `$HOME` reach, so
`bootstrap.sh` installs the package but does not link the config. One-time manual step
after `bootstrap.sh`:

```bash
sudo mkdir -p /etc/keyd
sudo ln -sf ~/dotfiles/keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

`gh`'s `~/.config/gh/hosts.yml` is tracked here as-is (no OAuth token present at time of
writing, since this `gh` install uses a credential helper) — double check it's still
token-free before pushing changes from another machine.

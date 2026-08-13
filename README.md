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
| `hypr` | Hyprland (Lua config): `hyprland.lua`, `hyprpaper.conf`, `hypridle.conf`, `hyprsunset.conf` |
| `waybar` | waybar config + `themes/{athena,mono,nova}` (theme switch via symlinks, see `waybar-theme-switch.sh`) |
| `scripts` | `~/.local/bin`: `powermenu.sh`, `waybar-theme-switch.sh`, `hyprshot-region`, `set-wallpaper` |

Not tracked here on purpose: shell/app history, caches, `.ssh`/`.gnupg`/other credential
material, `.oh-my-zsh` (upstream framework, bootstrapped separately below), and a few stale/
unused files left on disk (`hyprland-gui.lua`, `hyprrice/`, `rofi-themes-collection/`).

## Install (fresh machine)

```bash
sudo pacman -S stow git

# oh-my-zsh first — .zshrc sources $ZSH/oh-my-zsh.sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

git clone <this-repo-url> ~/dotfiles
cd ~/dotfiles
```

A fresh account usually already has a stock `.bashrc`/`.bash_profile`/`.gitconfig` (from
`/etc/skel` or first-run setup). Stow refuses to overwrite real files, so move those aside
first:

```bash
mkdir -p ~/.dotfiles-stock-backup
for f in .bashrc .bash_profile .gitconfig; do
  [ -e "$HOME/$f" ] && [ ! -L "$HOME/$f" ] && mv "$HOME/$f" ~/.dotfiles-stock-backup/
done
```

Then:

```bash
./install.sh
```

## Verify

```bash
readlink -f ~/.zshrc ~/.config/hypr/hyprland.lua ~/.config/waybar/config.jsonc
# each should resolve back into ~/dotfiles/...

hyprctl reload      # config loads clean, wallpaper appears
rofi -show drun      # spotlight-dark theme applied
git -C ~/dotfiles status   # clean
```

`gh`'s `~/.config/gh/hosts.yml` is tracked here as-is (no OAuth token present at time of
writing, since this `gh` install uses a credential helper) — double check it's still
token-free before pushing changes from another machine.

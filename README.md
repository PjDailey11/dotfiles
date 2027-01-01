<div align="center">

# dotfiles

**Arch Linux · Hyprland · Waybar · Kitty · Neovim · VS Code**

A dual-monitor Wayland desktop with switchable themes and a C, C++, Rust, Go, Zig and Java toolchain.

<img src="assets/desktop.png" alt="Desktop with the nova theme: three red Waybar islands over a black Batman Beyond wallpaper" width="100%">

[Install](#install) · [Keys](#keys) · [Themes](#themes) · [Development](#development) · [Layout](#layout)

</div>

---

## At a glance

| | |
|---|---|
| **Compositor** | Hyprland |
| **Bar · launcher** | Waybar · Rofi |
| **Notifications · lock · logout** | SwayNC · Hyprlock · wlogout |
| **Terminal · shell** | Kitty · Zsh with Powerlevel10k |
| **Editors** | Neovim · VS Code |
| **Files · browser** | Nemo · Firefox |
| **Hardware** | Intel i5-12400 · NVIDIA RTX 3060 Ti |

## Install

```bash
git clone https://github.com/PjDailey11/dotfiles ~/dotfiles
cd ~/dotfiles
./bootstrap.sh --dry-run   # preview
./bootstrap.sh
```

`bootstrap.sh` installs the packages, sets up Rust and the VS Code extensions, then runs `install.sh` to symlink the configs. Existing files are moved to `~/.dotfiles-backup-<timestamp>/`. Re-run `./install.sh` after adding or moving files.

> [!NOTE]
> This is a personal setup. Before using it, change the git identity in `git/.gitconfig`, the monitor rules in `hypr/hyprland.lua`, and the `/home/pj` paths. Wallpapers are not included.

## Keys

| Key | Action |
|---|---|
| `Super` `T` | Terminal |
| `Super` `Space` | App launcher |
| `Super` `B` / `F` / `M` | Browser / files / music |
| `Super` `Q` | Close window |
| `Super` `H` `J` `K` `L` | Move focus |
| `Super` `Shift` `H` `J` `K` `L` | Move window |
| `Super` `N` / `Super` `Ctrl` `N` | Minimize / restore |
| `Super` `V` | Clipboard history |
| `Super` `Shift` `P` | Screenshot a region |
| `Super` `Shift` `X` / `Q` | Lock / logout menu |
| `Super` `/` | Show all keybinds |

## Themes

Four themes: `nova`, `mono`, `athena` and `wallpaper`.

| Key | Action |
|---|---|
| `Super` `Shift` `W` | Switch Waybar, Hyprlock, wlogout, Rofi and Qt together |
| `Super` `Shift` `G` | Regenerate the `wallpaper` theme with matugen |

Edit files under `themes/<name>/`, not the `current` pointer links.

## Development

| Language | Toolchain | Language server |
|---|---|---|
| C, C++ | GCC, Clang, CMake, Ninja, ccache | clangd |
| Rust | rustup | rust-analyzer |
| Go | go, Delve | gopls |
| Zig | zig | zls |
| Java | OpenJDK 27 and 25, Maven, Gradle | Red Hat Java |

Shell defaults make CMake write `compile_commands.json` and build through ccache.

## Layout

| Directory | Target |
|---|---|
| `bash`, `zsh`, `tmux`, `git`, `npm` | `~/` |
| `btop`, `cava`, `fastfetch`, `fontconfig`, `gh`, `htop`, `hypr`, `kitty`, `lazygit`, `matugen`, `nvim`, `nwg-look`, `qt6ct`, `rtk`, `swaync`, `waybar`, `wlogout`, `xsettingsd` | `~/.config/<dir>` |
| `gtk`, `misc-config` | `~/.config/` |
| `rofi` | `~/.config/rofi`, `~/.local/share/rofi/themes` |
| `scripts` | `~/.local/bin` |
| `vscode` | `~/.config/Code/User/settings.json` |
| `keyd`, `udev` | `/etc` (manual) |

## Manual steps

**keyd** (Caps Lock: tap for Esc, hold for Ctrl):

```bash
sudo ln -sf ~/dotfiles/keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

**Keyboard battery in Waybar** (Aula on the Compx 2.4G receiver):

```bash
sudo cp ~/dotfiles/udev/70-aula-battery.rules /etc/udev/rules.d/
sudo udevadm control --reload && sudo udevadm trigger
```

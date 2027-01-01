#!/usr/bin/env bash
# Symlink every file in this repo to its place under $HOME.
# Existing real files at a target are moved to ~/.dotfiles-backup-<timestamp>/.
# Pointer symlinks tracked in the repo (current theme) are copied only if missing,
# so the active theme chosen by desktop-theme-switch.sh is never reset.
#
# Usage: ./install.sh [--dry-run]
set -euo pipefail
cd "$(dirname "$0")"
repo="$(pwd)"

dry_run=false
[ "${1:-}" = "--dry-run" ] && dry_run=true
run() { if $dry_run; then echo "+ $*"; else "$@"; fi; }

# source (file or dir in repo) -> target path
links=(
	"bash/.bashrc            $HOME/.bashrc"
	"bash/.bash_profile      $HOME/.bash_profile"
	"zsh/.zshrc              $HOME/.zshrc"
	"zsh/.p10k.zsh           $HOME/.p10k.zsh"
	"tmux/.tmux.conf         $HOME/.tmux.conf"
	"git/.gitconfig          $HOME/.gitconfig"
	"npm/.npmrc              $HOME/.npmrc"
	"gtk                     $HOME/.config"
	"misc-config             $HOME/.config"
	"rofi/config.rasi        $HOME/.config/rofi/config.rasi"
	"rofi/themes             $HOME/.local/share/rofi/themes"
	"scripts                 $HOME/.local/bin"
	"vscode/settings.json    $HOME/.config/Code/User/settings.json"
)
for pkg in btop cava fastfetch fontconfig gh htop hypr kitty lazygit matugen nvim \
	nwg-look qt6ct rtk swaync waybar wlogout xsettingsd; do
	links+=("$pkg $HOME/.config/$pkg")
done

backup_dir="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

link_one() { # repo-relative source file, absolute target
	local src="$1" dst="$2"
	if [ -L "$src" ]; then # theme pointer: seed once, never overwrite
		[ -e "$dst" ] || [ -L "$dst" ] || { run mkdir -p "$(dirname "$dst")"; run cp -P "$src" "$dst"; }
		return
	fi
	if [ -e "$dst" ] && [ ! -L "$dst" ]; then
		echo "backing up $dst"
		run mkdir -p "$(dirname "$backup_dir/${dst#"$HOME"/}")"
		run mv "$dst" "$backup_dir/${dst#"$HOME"/}"
	fi
	run mkdir -p "$(dirname "$dst")"
	run ln -sfn "$repo/$src" "$dst"
}

for entry in "${links[@]}"; do
	read -r src dst <<<"$entry"
	if [ -d "$src" ]; then
		while IFS= read -r -d '' f; do
			link_one "$f" "$dst/${f#"$src"/}"
		done < <(find "$src" \( -type f -o -type l \) -print0)
	else
		link_one "$src" "$dst"
	fi
done

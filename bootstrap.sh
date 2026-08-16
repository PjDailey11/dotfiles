#!/usr/bin/env bash
# Fresh-machine setup: installs packages, backs up anything already at a
# target path that isn't already one of this repo's symlinks, then stows.
#
# Usage: ./bootstrap.sh [--dry-run]
# --dry-run prints what would happen without installing or moving anything.
set -euo pipefail
cd "$(dirname "$0")"

dry_run=false
[ "${1:-}" = "--dry-run" ] && dry_run=true

run() {
	if $dry_run; then
		echo "+ $*"
	else
		"$@"
	fi
}

command -v stow >/dev/null || {
	echo "Installing GNU Stow..."
	run sudo pacman -S --needed --noconfirm stow
}

if [ -s packages-aur.lst ] && ! command -v paru >/dev/null; then
	echo "Installing paru (needed for AUR packages)..."
	run bash -c '
		tmp=$(mktemp -d)
		git clone https://aur.archlinux.org/paru-bin.git "$tmp/paru-bin"
		(cd "$tmp/paru-bin" && makepkg -si --noconfirm)
		rm -rf "$tmp"
	'
fi

echo "Installing native packages..."
run sudo pacman -S --needed --noconfirm - <packages.lst

if [ -s packages-aur.lst ]; then
	echo "Installing AUR packages..."
	run paru -S --needed --noconfirm - <packages-aur.lst
fi

echo "Backing up any pre-existing files that would conflict with stow..."
backup_dir="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
for pkg in */; do
	pkg="${pkg%/}"
	[ -d "$pkg" ] || continue
	while IFS= read -r -d '' file; do
		rel="${file#"$pkg"/}"
		target="$HOME/$rel"
		if [ -e "$target" ] || [ -L "$target" ]; then
			resolved="$(readlink -f "$target" 2>/dev/null || true)"
			case "$resolved" in
			"$(pwd)"/*) continue ;; # already one of our own symlinks
			esac
			echo "backing up $target"
			run mkdir -p "$(dirname "$backup_dir/$rel")"
			run mv "$target" "$backup_dir/$rel"
		fi
	done < <(find "$pkg" -type f -print0)
done

echo "Stowing..."
run ./install.sh

echo "Done."

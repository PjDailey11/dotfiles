#!/usr/bin/env bash
# Fresh-machine setup: installs packages, backs up anything already at a
# target path, then symlinks everything via install.sh.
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

if command -v rustup >/dev/null; then
	echo "Setting up Rust..."
	run rustup default stable
	run rustup component add rust-analyzer rust-src clippy rustfmt
fi

if command -v code >/dev/null; then
	echo "Installing VS Code extensions..."
	while read -r ext; do run code --install-extension "$ext" </dev/null; done <vscode/extensions.txt
fi

echo "Linking..."
./install.sh "$@"

echo "Done."

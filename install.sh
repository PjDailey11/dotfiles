#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

command -v stow >/dev/null || {
  echo "GNU Stow not found. Install it first: sudo pacman -S stow"
  exit 1
}

stow -v -t "$HOME" */

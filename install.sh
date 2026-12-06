#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME"

if ! command -v stow &>/dev/null; then
  printf 'Error: GNU Stow is not installed.\n' >&2
  exit 1
fi

cd "$DOTFILES_DIR"

stow \
  --no-folding \
  --target="$TARGET_DIR" \
  --restow \
  .

printf 'Dotfiles successfully installed.\n'

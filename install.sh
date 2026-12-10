#!/bin/sh
# Link every script in bin/ into ~/.local/bin (or $BIN_DIR).
set -e
REPO=$(cd "$(dirname "$0")" && pwd)
BIN_DIR=${BIN_DIR:-$HOME/.local/bin}
mkdir -p "$BIN_DIR"

for src in "$REPO"/bin/*; do
  name=$(basename "$src")
  dest="$BIN_DIR/$name"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.bak"
    echo "backed up existing $dest -> $dest.bak"
  fi
  ln -sf "$src" "$dest"
  echo "linked $dest -> $src"
done

case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "note: add $BIN_DIR to your PATH" ;;
esac

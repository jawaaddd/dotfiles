#!/usr/bin/env bash

DOTFILES_CONFIG="$HOME/dotfiles/.config"
CONFIG="$HOME/.config"

echo "Removing existing symlinks from $CONFIG..."
find "$CONFIG" -maxdepth 1 -xtype l -print -delete

echo ""
echo "Creating symlinks for dotfiles subdirectories..."
for dir in "$DOTFILES_CONFIG"/*/; do
    name="$(basename "$dir")"
    target="$CONFIG/$name"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "  Skipping $name — a real directory already exists at $target"
        continue
    fi

    ln -s "$dir" "$target"
    echo "  Linked: $target -> $dir"
done

echo ""
echo "Done."

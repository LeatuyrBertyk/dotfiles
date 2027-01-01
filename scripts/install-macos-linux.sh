#!/bin/bash

# Go to dotfiles directory
cd ~/Documents/dotfiles/config || exit

# For zsh:
# If not need, comment two lines below.
echo "Linking with zsh..."
stow -t ~ zsh

# For VSCode:
# If not need, comment two lines below.
echo "Linking with vscode..."
stow -t ~/.config/Code/User vscode

# For RSCode:
# If not need, comment two lines below.
echo "Linking with rscode..."
stow -t ~/.rscode/User rscode

# For global agent skills (Zed & Gemini/Antigravity):
# Use hardlinks instead of symlinks so security hooks (view_file) do not block reading outside allowed paths.
# If not need, comment the block below.
echo "Linking with agents-skills..."
if [ -d "agents-skills" ]; then
  for target in ~/.agents/skills ~/.gemini/config/skills; do
    mkdir -p "$target"
    (
      cd agents-skills || exit
      find . -mindepth 1 -type d | while IFS= read -r subdir; do
        [ -L "$target/$subdir" ] && rm -f "$target/$subdir"
        mkdir -p "$target/$subdir"
      done
      find . -type f | while IFS= read -r file; do
        rm -f "$target/$file"
        ln "$file" "$target/$file" 2>/dev/null || cp -f "$file" "$target/$file"
      done
    )
  done
fi

# For others:
# If not need configure any tool, remove it.
# If not all, comment five lines below.
for dir in alacritty fish ghostty git kitty lazygit mise nvim nvim-craftzdog nvim-josean tmux tmux-josean vim wezterm zed; do
  if [ -d "$dir" ]; then
    echo "Linking with $dir..."
    mkdir -p ~/.config/"$dir"
    stow -t ~/.config/"$dir" "$dir"
  fi
done

# Stowing completion notification:
echo "Completed!"

if type -q eza
    # Bright white for current user & group in eza (ll / lla)
    set -gx EZA_COLORS "uu=1;38;2;255;255;255:gu=1;38;2;255;255;255"
    alias ll "eza -l -g --icons"
    alias lla "ll -a"
end

# Inkdrop
set -gx INKDROP_HOME ~/.inkdrop

# Fzf
set -g FZF_PREVIEW_FILE_CMD "bat --style=numbers --color=always --line-range :500"
set -g FZF_LEGACY_KEYBINDINGS 0

if type -q eza
    # Bright white for current user & group in eza (ll / lla)
    set -gx EZA_COLORS "uu=1;38;2;255;255;255:gu=1;38;2;255;255;255"
    alias ll "eza -l -g --icons"
    alias lla "ll -a"
end

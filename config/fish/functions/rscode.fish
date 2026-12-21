function rscode
    ~/.local/bin/rscode.AppImage $argv >/dev/null 2>&1 &
    disown
end

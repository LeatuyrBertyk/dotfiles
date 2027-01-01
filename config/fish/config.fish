set fish_greeting ""

set -gx TERM xterm-256color

# theme
#set -g theme_color_scheme terminal-dark
set -g fish_prompt_pwd_dir_length 1
set -g theme_display_user yes
set -g theme_hide_hostname no
set -g theme_hostname always

# aliases
alias ls "ls -p -G"
alias la "ls -A"
alias ll "ls -l"
alias lla "ll -A"
alias fd fdfind
alias build "time g++ main.cpp -g -o run.exe"
alias buildlray "gcc main.c -o app -lraylib -lGL -lm -lpthread -ldl -lrt -lX11"
alias app "./app"
alias buildall "time g++ *.cpp -g -o run.exe"
alias run "./run.exe"
alias cmbuild 'mkdir -p build && cd build && cmake .. && cmake --build . && cd ..'
alias cmrun build/bin/app
alias python python3
alias y yazi
alias g lazygit
if type -q rg
    alias grep rg
end
alias c claude
alias claude-yolo "claude --dangerously-skip-permissions"
alias drp "sudo docker run --name postgres-1 -v (pwd):/app -w /app -e POSTGRES_PASSWORD=mysecret -d -p 5432:5432 postgres:16-alpine"
alias dpsql "sudo docker exec -it postgres-1 psql -U postgres"
alias rundpsql "sudo docker exec -i postgres-1 psql -U postgres -f"

# command -qv nvim && alias vim nvim
set -gx EDITOR nvim
alias nvim-craftzdog "env NVIM_APPNAME=nvim-craftzdog nvim"
alias nvim-josean "env NVIM_APPNAME=nvim-josean nvim"

set -gx PATH bin $PATH
set -gx PATH ~/bin $PATH
set -gx PATH ~/.local/bin $PATH

# Bat
set -gx PATH ~/.cargo/bin $PATH
set -gx BAT_THEME "Solarized (dark)"

# NodeJS
set -gx PATH node_modules/.bin $PATH

# Go
set -g GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

# Modern CLI tools (bottom, procs, navi)
if type -q btm
    alias top btm
end
if type -q procs
    alias ps procs
end
if status is-interactive; and type -q navi
    navi widget fish | source
end

switch (uname)
    case Darwin
        source (dirname (status --current-filename))/config-osx.fish
    case Linux
        source (dirname (status --current-filename))/config-linux.fish
    case '*'
        source (dirname (status --current-filename))/config-windows.fish
end

set LOCAL_CONFIG (dirname (status --current-filename))/config-local.fish
if test -f $LOCAL_CONFIG
    source $LOCAL_CONFIG
end

# Load local secrets (outside git)
if test -f "$HOME/.config/secrets.env"
    source "$HOME/.config/secrets.env"
end

# Solarized Osaka Dark colors for Fish syntax highlighting
set -g fish_color_normal 839395
set -g fish_color_command 29a298
set -g fish_color_keyword d23681
set -g fish_color_quote b28500
set -g fish_color_redirection 839395
set -g fish_color_end c94c16
set -g fish_color_error db302d
set -g fish_color_param 6d71c4
set -g fish_color_comment 576d74
set -g fish_color_selection --background=002c38
set -g fish_color_search_match --background=002c38
set -g fish_color_operator 849900
set -g fish_color_escape d23681
set -g fish_color_autosuggestion 576d74
set -g fish_pager_color_progress 576d74
set -g fish_pager_color_prefix 29a298
set -g fish_pager_color_completion 839395
set -g fish_pager_color_description 576d74
set -g fish_pager_color_selected_background --background=002c38

# FZF (Ctrl+O / Ctrl+F / Ctrl+R) - Solarized Osaka Dark
set -gx FZF_DEFAULT_OPTS (string join " " -- \
    --highlight-line \
    --layout=reverse \
    --info=inline-right \
    --border=rounded \
    --ansi \
    --multi \
    --color=bg+:#002c38 \
    --color=bg:#001419 \
    --color=border:#576d74 \
    --color=fg:#839395 \
    --color=fg+:#eee8d5 \
    --color=gutter:#001419 \
    --color=header:#268bd3 \
    --color=hl+:#29a298 \
    --color=hl:#b28500 \
    --color=info:#576d74 \
    --color=marker:#c94c16 \
    --color=pointer:#29a298 \
    --color=prompt:#268bd3 \
    --color=query:#9eabac:regular \
    --color=scrollbar:#063540 \
    --color=separator:#063540 \
    --color=spinner:#29a298 \
    "--bind=ctrl-d:page-down" \
    "--bind=ctrl-u:page-up" \
    "--bind=alt-j:preview-down" \
    "--bind=alt-k:preview-up" \
)

# Hermes Agent command
fish_add_path "$HOME/.local/bin"

# Automatically show *.ipynb in Zed
set -Ux LOCAL_NOTEBOOK_DEV 1

# My zshrc setting
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

# Set theme
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Set default terminal
source $ZSH/oh-my-zsh.sh

export EDITOR="nvim"
alias nvim-craftzdog="NVIM_APPNAME=nvim-craftzdog nvim"
alias nvim-josean="NVIM_APPNAME=nvim-josean nvim"
alias build="time g++ main.cpp -g -o run.exe"
alias buildlray="gcc main.c -o app -lraylib -lGL -lm -lpthread -ldl -lrt -lX11"
alias app="./app"
alias buildall="time g++ *.cpp -g -o run.exe"
alias run="./run.exe"
alias cmbuild='mkdir -p build && cd build && cmake .. && cmake --build . && cd ..'
alias cmrun='build/bin/app'
alias python="python3"
alias y="yazi"
alias g git
alias c claude
alias claude-yolo "claude --dangerously-skip-permissions"
alias nvimfzf "nvim (fzf)"

alias drp "sudo docker run --name postgres-1 -v (pwd):/app -w /app -e POSTGRES_PASSWORD=mysecret -d -p 5432:5432 postgres:16-alpine"
alias dpsql "sudo docker exec -it postgres-1 psql -U postgres"
alias runsql "sudo docker exec -i postgres-1 psql -U postgres -f"

# Eza (Better ls)
export EZA_COLORS="uu=1;38;2;255;255;255:gu=1;38;2;255;255;255"
alias ls="eza --icons=always"
alias tree="eza --tree --icons"
alias treefull="eza --tree --icons --long"

# Cargo binaries (bottom, procs, navi, ...)
export PATH="$HOME/.cargo/bin:$PATH"

# Ripgrep (Better grep)
if command -v rg >/dev/null 2>&1; then
  alias grep="rg"
fi

# Bottom (Better top)
if command -v btm >/dev/null 2>&1; then
  alias top="btm"
fi

# Procs (Better ps)
if command -v procs >/dev/null 2>&1; then
  alias ps="procs"
fi

# Navi (Interactive cheatsheet, Ctrl+G)
if command -v navi >/dev/null 2>&1; then
  eval "$(navi widget zsh)"
fi

# Zoxide (Better cd)
eval "$(zoxide init zsh)"
alias cd="z"

# export GTK_IM_MODULE=ibus
# export QT_IM_MODULE=ibus
# export XMODIFIERS=@im=ibus

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH="$PATH:/home/leatuyrbertyk/.local/bin"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Load local secrets (outside git)
[ -f "$HOME/.config/secrets.env" ] && source "$HOME/.config/secrets.env"

# Vite+ bin (https://viteplus.dev)
. "/home/leatuyrbertyk/.config/vite-plus/env"

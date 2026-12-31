# Prerequisites & tool installation guide

Install the tools, libraries, fonts, and plugin managers listed below **before** running `scripts/install-macos-linux.sh` or copying configurations on Windows (see the root [README.md](../README.md)).

## Contents

- [Tool matrix](#tool-matrix)
- [Ubuntu / Debian (Linux)](#ubuntu--debian-linux)
- [macOS (Homebrew)](#macos-homebrew)
- [Windows (Scoop & PowerShell 7)](#windows-scoop--powershell-7)
- [Fonts](#fonts)
- [Shell & multiplexer plugin managers](#shell--multiplexer-plugin-managers)
- [Optional tools & extras](#optional-tools--extras)
- [Verification checklist](#verification-checklist)

## Tool matrix

Every tool below is referenced directly by one or more configuration files in this repository.

| Category | Tools / Libraries | Referenced In |
| :--- | :--- | :--- |
| **Dotfiles & Build** | `git`, `curl`, `stow`, `gcc`/`g++`, `cmake`, `mise` | `scripts/install-macos-linux.sh`, `config/mise/config.toml`, `config/nvim/`, `config/git/` |
| **Terminals** | `kitty`, `ghostty` *(choose at least one)*; optional: `alacritty`, `wezterm`, `iTerm2`, Windows Terminal | `config/kitty/`, `config/ghostty/`, `config/alacritty/`, `config/wezterm/` |
| **Shells** | `fish` *(default Linux/macOS)*, `zsh` *(optional)*, PowerShell 7 *(Windows)* | `config/fish/`, `config/zsh/`, `config/powershell/` |
| **Multiplexer & TUI** | `tmux`, `tpm`, `lazygit`, `yazi`, `bottom` (`btm`) | `config/tmux/`, `config/lazygit/`, `config/fish/config.fish`, `config/zsh/.zshrc`, `config/powershell/` |
| **CLI Search & Utils** | `fzf`, `ripgrep`, `fd`, `eza`, `bat`, `procs`, `navi`, `ghq`, `zoxide` *(Zsh)* | `config/fish/`, `config/zsh/`, `config/powershell/`, `config/nvim/` |
| **Editors** | `neovim` (>= 0.9.0, LuaJIT); optional: `vim`, VSCode, Zed, RSCode | `config/nvim/`, `config/vim/`, `config/vscode/`, `config/zed/`, `config/rscode/` |
| **Workflow & Publishing** | `silicon` (`cap`), `quarto` (`md`), `evince` (`md preview`), `pandoc`, `xelatex`, `latexmk`, `typst`, `poppler-utils` (`pdftotext`, `pdfinfo`) | `config/fish/functions/`, `config/agents-skills/hcmus-report-workflow/` |
| **Cloud & Integrations** | `rclone` (Google Drive), `gh` (GitHub CLI), `npx` / Node.js (Zed MCP servers: GitHub & Notion) | `config/zed/settings.json`, `config/agents-skills/hcmus-report-workflow/` |
| **Runtimes (`mise`)** | `node`, `python`, `rust`, `ruby`, `bun`, `ghq` | `config/mise/config.toml` |
| **Fonts** | BlexMono Nerd Font, PlemolJP Console NF, Hack Nerd Font | `kitty`, `ghostty`, `alacritty`, `wezterm`, `vscode`, `zed`, `cap.fish` |

---

## Ubuntu / Debian (Linux)

### 1. Core system packages & CLI tools

```bash
sudo apt update && sudo apt install -y \
  git curl wget unzip stow \
  build-essential cmake pkg-config \
  fish tmux fzf ripgrep fd-find bat eza \
  neovim
```

> [!NOTE]
> On Ubuntu, `bat` may be installed as `batcat`. Link it into `~/.local/bin` so `fzf` previews work out of the box:
>
> ```bash
> mkdir -p ~/.local/bin
> ln -sf "$(which batcat)" ~/.local/bin/bat
> ```

### 2. `mise` (runtime version manager)

`mise` installs the runtimes declared in [config/mise/config.toml](../config/mise/config.toml) (`node`, `python`, `rust`, `ruby`, `bun`, `ghq`):

```bash
curl https://mise.run | sh
```

After stowing `config/mise`, install all configured runtimes in one command:

```bash
~/.local/bin/mise install
```

### 3. Terminal emulator (pick one or more)

- **Kitty (recommended on Linux):**
  ```bash
  sudo apt install -y kitty
  ```
- **Ghostty:** Follow the official package instructions at [ghostty.org/docs/install/binary](https://ghostty.org/docs/install/binary).
- **Alacritty / WezTerm (optional):**
  ```bash
  # Alacritty
  sudo apt install -y alacritty
  ```
  For WezTerm, follow the APT repository setup at [wezterm.org/install/linux](https://wezterm.org/install/linux.html).

### 4. TUI & Rust CLI tools (`lazygit`, `yazi`, `bottom`, `procs`, `navi`)

- **lazygit:**
  ```bash
  LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": *"v\K[^"]*')
  curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
  tar xf lazygit.tar.gz lazygit
  sudo install lazygit -D -t /usr/local/bin/
  rm -f lazygit lazygit.tar.gz
  ```
- **yazi** (requires Rust/Cargo via `mise` or prebuilt binary from [yazi releases](https://github.com/sxyazi/yazi/releases)):
  ```bash
  cargo install --locked yazi-fm yazi-cli
  ```
- **bottom (`btm`), procs & navi** (installed via Cargo into `~/.cargo/bin`):
  ```bash
  cargo install --locked bottom procs navi
  ```
- **navi cheatsheet repository** (`denisidoro/cheats`):
  ```bash
  navi repo add denisidoro/cheats
  ```

### 5. Workflow, publishing & cloud sync dependencies (`cap`, `md`, `hcmus-report-workflow`)

- **For `md` & Quarto publishing (Quarto CLI - bundles Pandoc & Typst for `< 1s` live preview and PDF/HTML publishing):**
  ```bash
  wget https://quarto.org/download/latest/quarto-linux-amd64.deb
  sudo dpkg -i quarto-linux-amd64.deb
  sudo apt-get install -f -y
  rm -f quarto-linux-amd64.deb
  ```
- **For academic PDF publishing & live preview (`xelatex`, `latexmk`, `pandoc`, `poppler-utils`, `evince`, `typst`):**
  ```bash
  sudo apt install -y \
    pandoc texlive-xetex texlive-fonts-recommended texlive-latex-extra latexmk \
    poppler-utils evince
  cargo install --locked typst-cli
  ```
- **For Google Drive & GitHub integrations (`rclone`, `gh`):**
  ```bash
  sudo apt install -y rclone gh
  ```
  *(If the Ubuntu repository version of `rclone` is outdated, install the latest release via `sudo -v && curl https://rclone.org/install.sh | sudo bash`.)*
- **For `cap` (code screenshots via `silicon`):**
  ```bash
  sudo apt install -y libfreetype6-dev libfontconfig1-dev libxcb-shape0-dev libxcb-xfixes0-dev libharfbuzz-dev
  cargo install silicon
  ```

### 6. Optional editors (Linux)

- **Vim:** `sudo apt install -y vim`
- **Zed:**
  ```bash
  curl -f https://zed.dev/install.sh | sh
  ```
- **Visual Studio Code:** Download the `.deb` package from [code.visualstudio.com](https://code.visualstudio.com/).

---

## macOS (Homebrew)

Ensure [Homebrew](https://brew.sh/) and Xcode Command Line Tools (`xcode-select --install`) are installed first.

### 1. Core CLI tools, shell, multiplexer & editors

```bash
brew install \
  git curl stow cmake mise \
  fish tmux neovim \
  fzf ripgrep fd eza bat bottom procs navi ghq gh \
  lazygit yazi rclone \
  silicon pandoc poppler typst
```

Import the default `navi` cheatsheet repository:

```bash
navi repo add denisidoro/cheats
```

After stowing `config/mise`, install all runtimes (`node`, `python`, `rust`, `ruby`, `bun`, `ghq`):

```bash
mise install
```

### 2. Terminal emulators & GUI apps (pick what you use)

```bash
# Recommended terminal on macOS
brew install --cask ghostty

# Alternative terminals (optional)
brew install --cask kitty alacritty wezterm iterm2

# Optional editors
brew install --cask visual-studio-code zed

# Academic Markdown/Quarto publishing (`md` & `quarto`)
brew install --cask quarto

# Optional: TeX engine for Quarto / Pandoc XeLaTeX PDF export
brew install --cask basictex
```

---

## Windows (Scoop & PowerShell 7)

### 1. Prerequisites

1. Install **Windows Terminal** and **PowerShell 7** from the Microsoft Store.
2. Open **PowerShell 7** and install [Scoop](https://scoop.sh/):
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```

### 2. Core CLI tools & editors via Scoop

```powershell
scoop bucket add extras
scoop install git curl neovim lazygit nodejs fzf ripgrep fd bottom procs navi oh-my-posh
navi repo add denisidoro/cheats
```

Optional tools:

```powershell
# Optional editors, terminals & cloud/publishing tools
scoop install vim vscode wezterm alacritty gh rclone quarto pandoc typst poppler
```

- **Zed (Windows):** Download from [zed.dev](https://zed.dev/).
- **MSYS2 (for C/C++ `clangd` in Neovim):** Install from [msys2.org](https://www.msys2.org/) (or `scoop install msys2`), then follow the `pacman` step in [README.md](../README.md#neovim-setup).

### 3. PowerShell modules (required by `user_profile.ps1`)

Run inside **PowerShell 7**:

```powershell
Install-Module -Name posh-git -Scope CurrentUser -Force
Install-Module -Name Terminal-Icons -Scope CurrentUser -Force
Install-Module -Name PSReadLine -Scope CurrentUser -Force -SkipPublisherCheck
Install-Module -Name PSFzf -Scope CurrentUser -Force
Install-Module -Name z -Scope CurrentUser -Force
```

---

## Fonts

Install the following Nerd Fonts so icons, statuslines, and `cap` screenshots render correctly:

| Font | Used By | Source |
| :--- | :--- | :--- |
| **BlexMono Nerd Font** | Kitty, Ghostty, Zed terminal | [Nerd Fonts Downloads](https://www.nerdfonts.com/font-downloads) |
| **PlemolJP Console NF** | Alacritty, WezTerm, VSCode terminal | [yuru7/PlemolJP Releases](https://github.com/yuru7/PlemolJP/releases) |
| **Hack Nerd Font** | Zed, VSCode editor, `cap` (`silicon`), Windows | [Nerd Fonts Downloads](https://www.nerdfonts.com/font-downloads) |

- **Linux:** Extract `.ttf`/`.otf` files to `~/.local/share/fonts/` and refresh the font cache:
  ```bash
  fc-cache -fv
  ```
- **macOS (Homebrew):**
  ```bash
  brew install --cask font-blex-mono-nerd-font font-hack-nerd-font font-plemol-jp-nf
  ```
- **Windows (Scoop):**
  ```powershell
  scoop bucket add nerd-fonts
  scoop install Hack-NF BlexMono-NF
  ```

---

## Shell & multiplexer plugin managers

### Fish (`fisher` & plugins)

Install [Fisher](https://github.com/jorgebucaran/fisher) inside a **Fish** shell:

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher install jorgebucaran/fisher
```

Once `config/fish` is stowed, sync all plugins listed in [config/fish/fish_plugins](../config/fish/fish_plugins) (`fzf.fish`, `tide@v6`, `z`, `nvm.fish`):

```fish
fisher update
```

### Tmux (`tpm`)

[config/tmux/tmux.conf](../config/tmux/tmux.conf) loads TPM from `~/.config/tmux/plugins/tpm`:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

After starting Tmux, press <kbd>Ctrl</kbd> + <kbd>t</kbd> <kbd>I</kbd> (capital `I`) to install configured plugins (`tmux-pain-control`).

### Zsh (optional)

Required only if you stow `config/zsh` ([.zshrc](../config/zsh/.zshrc)):

```bash
sudo apt install -y zsh zoxide   # or: brew install zsh zoxide

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

# Oh My Zsh plugins referenced in .zshrc
git clone https://github.com/zsh-users/zsh-autosuggestions \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
```

---

## Optional tools & extras

Referenced in shell aliases, wrapper functions, or custom keybindings - install only if you use them:

| Tool | Purpose | Install |
| :--- | :--- | :--- |
| **Docker** | PostgreSQL aliases (`drp`, `dpsql`, `rundpsql`) | [docs.docker.com/engine/install](https://docs.docker.com/engine/install/) |
| **Claude Code CLI** | Alias `c` / `claude-yolo` & Tmux popup (`<Prefix> y`) | `npm install -g @anthropic-ai/claude-code` |
| **Commitizen** | `lazygit` custom command (`C` -> `git cz`) | `npm install -g commitizen` |
| **Raylib** | C build alias `buildlray` | `sudo apt install -y libraylib-dev` / `brew install raylib` |
| **Miniconda (`conda`)** | Lazy-loaded via `config/fish/functions/conda.fish` | [docs.anaconda.com/miniconda](https://docs.anaconda.com/miniconda/) |
| **Hermes & `9router`** | Wrapper `config/fish/functions/hermes.fish` | Place `hermes` in `~/.local/bin`; `9router` runs via `npx` |
| **Vite+** | Shell env loaded in `config/fish/conf.d/vite-plus.fish` & `.zshrc` | [viteplus.dev](https://viteplus.dev) |
| **RSCode** | Launched via `config/fish/functions/rscode.fish` (`~/.local/bin/rscode.AppImage`) | Place AppImage at `~/.local/bin/rscode.AppImage` |

---

## Verification checklist

Run a quick check on macOS / Linux before executing `scripts/install-macos-linux.sh`:

```bash
for cmd in git gh stow fish tmux nvim fzf rg eza bat btm procs navi lazygit yazi mise rclone quarto pandoc xelatex pdftotext typst; do
  printf "%-10s : %s\n" "$cmd" "$(command -v "$cmd" || echo 'MISSING')"
done
```

Once everything you need is installed, proceed to the setup steps in [README.md](../README.md#macos--linux-setup), then configure GitHub, Notion, and Google Drive using [workflow/README.md](./README.md#service-integrations-setup).

# Workflow, keybindings & integrations reference

A complete reference for keyboard shortcuts, custom CLI utilities, secrets management, third-party service integrations (**GitHub**, **Notion**, **Google Drive**), and AI agent skills configured in this dotfiles repository for macOS and Linux.

> [!NOTE]
> **Notation conventions:**
> - <kbd>Ctrl</kbd> + <kbd>t</kbd> <kbd>c</kbd> means press <kbd>Ctrl</kbd> + <kbd>t</kbd>, release both keys, then press <kbd>c</kbd>.
> - In Tmux, the prefix key is remapped from <kbd>Ctrl</kbd> + <kbd>b</kbd> to <kbd>Ctrl</kbd> + <kbd>t</kbd> (`<Prefix>`).
> - In Neovim and Zed (Vim mode), the leader key is <kbd>Space</kbd> (`<Leader>`).

## Contents

- [Fish shell](#fish-shell)
- [Tmux](#tmux)
- [Neovim](#neovim)
- [Zed](#zed)
- [Lazygit](#lazygit)
- [Ripgrep](#ripgrep)
- [Bottom](#bottom)
- [Procs](#procs)
- [Navi](#navi)
- [Custom CLI utilities](#custom-cli-utilities)
- [Secrets & environment variables](#secrets--environment-variables)
- [Service integrations setup](#service-integrations-setup)
  - [GitHub configuration](#github-configuration)
  - [Notion configuration](#notion-configuration)
  - [Google Drive configuration](#google-drive-configuration)
- [AI agent skills & academic sync workflow](#ai-agent-skills--academic-sync-workflow)

---

## Fish shell

Interactive fuzzy finding is powered by `fzf` (`fzf.fish`), with reverse layout, inline status, and multi-select enabled by default (see [config.fish](../config/fish/config.fish) and [fish_user_key_bindings.fish](../config/fish/functions/fish_user_key_bindings.fish)).

| Shortcut | Action | Notes |
| :--- | :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>o</kbd> | Fuzzy-find files in the current directory | Composable mid-command with tools such as `nvim`, `cd`, or `mv` |
| <kbd>Ctrl</kbd> + <kbd>f</kbd> | Fuzzy-jump to a project or config directory | Searches `~/.config`, `ghq` repositories, local subdirectories, and `~/Developments` |
| <kbd>Ctrl</kbd> + <kbd>r</kbd> | Fuzzy-search command history | Inserts the selected command into the prompt |
| <kbd>Ctrl</kbd> + <kbd>g</kbd> | Open `navi` interactive cheatsheet widget | Inserts the selected command (or best match for the current input) into the prompt |
| <kbd>Ctrl</kbd> + <kbd>d</kbd> / <kbd>Ctrl</kbd> + <kbd>u</kbd> | Page down / up inside `fzf` | Navigates long result lists quickly |
| <kbd>Alt</kbd> + <kbd>j</kbd> / <kbd>Alt</kbd> + <kbd>k</kbd> | Scroll the `fzf` preview pane down / up | Useful when inspecting files before opening |
| <kbd>Ctrl</kbd> + <kbd>l</kbd> | Move cursor forward one character (`forward-char`) | Vim-like prompt navigation |
| <kbd>Ctrl</kbd> + <kbd>d</kbd> | Delete character under cursor (`delete-char`) | Prevents accidentally closing the terminal on EOF |

---

## Tmux

All bindings below use `<Prefix>` = <kbd>Ctrl</kbd> + <kbd>t</kbd> (configured in [tmux.conf](../config/tmux/tmux.conf) and [utility.conf](../config/tmux/utility.conf)).

### Window management

| Shortcut | Action |
| :--- | :--- |
| `<Prefix>` <kbd>c</kbd> | Create a new window |
| `<Prefix>` <kbd>p</kbd> | Switch to the previous window |
| `<Prefix>` <kbd>n</kbd> | Switch to the next window |
| `<Prefix>` <kbd>0</kbd>-<kbd>9</kbd> | Jump directly to a window by its index |
| <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>←</kbd> / <kbd>→</kbd> | Reorder the current window left or right |

### Pane management & popups

| Shortcut | Action |
| :--- | :--- |
| `<Prefix>` <kbd>\|</kbd> | Split pane vertically (side by side) |
| `<Prefix>` <kbd>-</kbd> | Split pane horizontally (top and bottom) |
| `<Prefix>` <kbd>h</kbd> / <kbd>j</kbd> / <kbd>k</kbd> / <kbd>l</kbd> | Move focus to the left / down / up / right pane |
| `<Prefix>` <kbd>e</kbd> | Close all panes except the active pane |
| `<Prefix>` <kbd>g</kbd> | Open `lazygit` in a floating popup (`80% × 80%`) for the current directory |
| `<Prefix>` <kbd>y</kbd> | Toggle a persistent Claude Code popup session scoped to the current directory |
| `<Prefix>` <kbd>r</kbd> | Reload `tmux.conf` without restarting Tmux |

---

## Neovim

Keybindings below are configured for **Normal** mode unless otherwise noted (see [keymaps.lua](../config/nvim/lua/config/keymaps.lua) and [options.lua](../config/nvim/lua/config/options.lua)).

### Switching presets (`NVIM_APPNAME`)

| Command | Config Directory | Notes |
| :--- | :--- | :--- |
| `nvim` | [config/nvim](../config/nvim/) | Personal default (LazyVim without Solarized Osaka) |
| `nvim-craftzdog` *(or `NVIM_APPNAME=nvim-craftzdog nvim`)* | [config/nvim-craftzdog](../config/nvim-craftzdog/) | Craftzdog preset with **Solarized Osaka** theme |
| `nvim-josean` *(or `NVIM_APPNAME=nvim-josean nvim`)* | [config/nvim-josean](../config/nvim-josean/) | Josean preset |

### Windows & tabs

| Shortcut | Action |
| :--- | :--- |
| <kbd>s</kbd><kbd>s</kbd> | Split window horizontally |
| <kbd>s</kbd><kbd>v</kbd> | Split window vertically |
| <kbd>s</kbd><kbd>h</kbd> / <kbd>s</kbd><kbd>j</kbd> / <kbd>s</kbd><kbd>k</kbd> / <kbd>s</kbd><kbd>l</kbd> | Move focus to the left / down / up / right split |
| <kbd>t</kbd><kbd>e</kbd> | Open a new tab (`:tabedit`) |
| <kbd>Tab</kbd> / <kbd>Shift</kbd> + <kbd>Tab</kbd> | Cycle to the next / previous tab |

> [!TIP]
> After creating a split (`ss` or `sv`) or a new tab (`te`), press <kbd>Space</kbd> <kbd>f</kbd><kbd>f</kbd> to immediately locate and open a file in that viewport.

### File & content search

| Shortcut | Action |
| :--- | :--- |
| <kbd>Space</kbd> <kbd>f</kbd><kbd>f</kbd> | Find and open files in the current workspace (Telescope) |
| <kbd>Space</kbd> <kbd>s</kbd><kbd>g</kbd> | Live-grep text across all files in the current directory |

### Integrated terminal

| Shortcut / Command | Action |
| :--- | :--- |
| <kbd>Space</kbd> <kbd>f</kbd><kbd>t</kbd> | Toggle a horizontal split terminal |
| `:Sterm` | Open a terminal in a bottom horizontal split (`botright split`) |
| `:Vterm` | Open a terminal in a right vertical split (`rightbelow vnew`) |

### Completion & line navigation

| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>n</kbd> | Insert | Select the next item in the completion menu |
| <kbd>Ctrl</kbd> + <kbd>p</kbd> | Insert | Select the previous item in the completion menu |
| <kbd>0</kbd> | Normal | Jump to the beginning of the current line |
| <kbd>$</kbd> (<kbd>Shift</kbd> + <kbd>4</kbd>) | Normal | Jump to the end of the current line |
| <kbd>gg</kbd> | Normal | Jump to the beginning of the file |
| <kbd>Shift</kbd> + <kbd>g</kbd> | Normal | Jump to the end of the file |

---

## Zed

Zed runs with Vim mode enabled and mirrors Neovim's split and navigation habits (see [keymap.json](../config/zed/keymap.json) and [settings.json](../config/zed/settings.json)).

| Shortcut | Mode / Context | Action |
| :--- | :--- | :--- |
| <kbd>s</kbd><kbd>s</kbd> / <kbd>s</kbd><kbd>v</kbd> | Normal | Split pane horizontally (down) / vertically (right) |
| <kbd>s</kbd><kbd>h</kbd> / <kbd>s</kbd><kbd>j</kbd> / <kbd>s</kbd><kbd>k</kbd> / <kbd>s</kbd><kbd>l</kbd> | Normal | Move focus to the left / down / up / right pane |
| <kbd>Space</kbd> <kbd>e</kbd> / <kbd>s</kbd><kbd>f</kbd> | Normal / Project Panel | Toggle focus on the Project Panel |
| <kbd>Space</kbd> <kbd>s</kbd><kbd>f</kbd> / <kbd>;</kbd><kbd>f</kbd> | Normal / Empty Pane | Open File Finder |
| <kbd>;</kbd><kbd>r</kbd> | Normal | Deploy workspace search |
| <kbd>;</kbd><kbd>e</kbd> / <kbd>;</kbd><kbd>s</kbd> / <kbd>;</kbd><kbd>t</kbd> | Normal | Open Diagnostics / Outline / Command Palette |
| <kbd>\\</kbd><kbd>\\</kbd> | Normal | Toggle Tab Switcher |
| <kbd>Space</kbd> <kbd>s</kbd><kbd>t</kbd> / <kbd>Ctrl</kbd> + <kbd>\`</kbd> | Normal / Terminal | Toggle integrated Terminal Panel |
| <kbd>Space</kbd> <kbd>v</kbd><kbd>t</kbd> | Normal / Empty Pane | Open a new center terminal tab |
| <kbd>Shift</kbd> + <kbd>j</kbd> / <kbd>k</kbd> | Visual | Move selected lines down / up |

---

## Lazygit

Launch `lazygit` from Fish with the `g` alias ([config.fish](../config/fish/config.fish)) or from anywhere in Tmux as a floating `80% × 80%` popup via `<Prefix>` <kbd>g</kbd> ([utility.conf](../config/tmux/utility.conf)). Custom behavior is defined in [config/lazygit/config.yml](../config/lazygit/config.yml) (`mouseEvents: false` for keyboard-first control and native text selection, plus <kbd>C</kbd> mapped to `git cz`).

> [!TIP]
> **Quick daily Git loop:**
> 1. Open Lazygit (`g` in Fish or `<Prefix>` <kbd>g</kbd> in Tmux).
> 2. In **Files** (<kbd>2</kbd>), press <kbd>Space</kbd> to stage individual files (or <kbd>a</kbd> to stage all). Press <kbd>Enter</kbd> on a file to stage specific hunks or lines.
> 3. Press <kbd>c</kbd> to write a commit message (or <kbd>Shift</kbd> + <kbd>c</kbd> for Commitizen `git cz`).
> 4. Press <kbd>Shift</kbd> + <kbd>p</kbd> (`P`) to push, or <kbd>p</kbd> to pull.

### Navigation & global

| Shortcut | Action |
| :--- | :--- |
| <kbd>1</kbd>-<kbd>5</kbd> | Jump directly to panel: **1** Status, **2** Files, **3** Branches, **4** Commits, **5** Stash |
| <kbd>h</kbd> / <kbd>l</kbd> | Switch to the previous / next panel |
| <kbd>[</kbd> / <kbd>]</kbd> | Switch sub-tabs inside the active panel (e.g. Local Branches / Remotes / Tags) |
| <kbd>j</kbd> / <kbd>k</kbd> | Move selection down / up |
| <kbd>Enter</kbd> / <kbd>Esc</kbd> | Drill into selected item (hunks, commit files) / go back |
| <kbd>/</kbd> | Filter items in the current panel |
| <kbd>?</kbd> / <kbd>x</kbd> | Open keybindings help / contextual action menu |
| <kbd>z</kbd> / <kbd>Ctrl</kbd> + <kbd>z</kbd> | Undo / redo the last Git action (uses reflog) |
| <kbd>q</kbd> | Quit Lazygit |

### Files, staging & sync

| Shortcut | Context | Action |
| :--- | :--- | :--- |
| <kbd>Space</kbd> | Files / Hunks | Stage or unstage the selected file, hunk, or line |
| <kbd>a</kbd> | Files | Stage or unstage all modified files |
| <kbd>v</kbd> | File Diff | Toggle visual range selection to stage/discard multiple lines |
| <kbd>d</kbd> | Files / Hunks | Discard changes (opens confirmation menu) |
| <kbd>e</kbd> | Files | Open selected file in `$EDITOR` (`nvim`) |
| <kbd>c</kbd> | Global | Commit staged changes (inline prompt) |
| <kbd>Shift</kbd> + <kbd>c</kbd> (`C`) | Files | Commit with **Commitizen** (`git cz`, custom command in `config.yml`) |
| <kbd>Shift</kbd> + <kbd>a</kbd> (`A`) | Files | Amend staged changes into the last commit |
| <kbd>p</kbd> / <kbd>Shift</kbd> + <kbd>p</kbd> (`P`) | Global | Pull from / Push to remote |
| <kbd>f</kbd> | Global | Fetch from remote |

### Branches, commits & stash

| Shortcut | Panel | Action |
| :--- | :--- | :--- |
| <kbd>n</kbd> | Branches (<kbd>3</kbd>) | Create a new branch from the current HEAD |
| <kbd>Space</kbd> | Branches (<kbd>3</kbd>) | Checkout selected branch |
| <kbd>Shift</kbd> + <kbd>m</kbd> (`M`) | Branches (<kbd>3</kbd>) | Merge selected branch into the current branch |
| <kbd>r</kbd> | Branches (<kbd>3</kbd>) | Rebase current branch onto the selected branch |
| <kbd>d</kbd> | Branches (<kbd>3</kbd>) | Delete selected branch |
| <kbd>r</kbd> / <kbd>s</kbd> / <kbd>f</kbd> | Commits (<kbd>4</kbd>) | Reword / Squash down / Fixup selected commit |
| <kbd>Ctrl</kbd> + <kbd>j</kbd> / <kbd>k</kbd> | Commits (<kbd>4</kbd>) | Move commit down / up (interactive rebase) |
| <kbd>t</kbd> / <kbd>g</kbd> | Commits (<kbd>4</kbd>) | Revert commit / Open reset menu (`soft`, `mixed`, `hard`) |
| <kbd>s</kbd> | Files (<kbd>2</kbd>) | Stash all changes (or <kbd>Shift</kbd> + <kbd>s</kbd> for stash options) |
| <kbd>Space</kbd> / <kbd>g</kbd> / <kbd>d</kbd> | Stash (<kbd>5</kbd>) | Apply / Pop / Drop selected stash entry |

---

## Ripgrep

`ripgrep` (`rg`) is a fast, `.gitignore`-aware recursive search tool that powers Neovim Telescope live grep (<kbd>Space</kbd> <kbd>s</kbd><kbd>g</kbd>) and **replaces `grep`** across all shell configurations in this repo:

- **Fish** ([config.fish](../config/fish/config.fish)): `alias grep rg` (when `rg` is installed)
- **Zsh** ([.zshrc](../config/zsh/.zshrc)): `alias grep="rg"` (when `rg` is installed)
- **PowerShell** ([user_profile.ps1](../config/powershell/user_profile.ps1)): `Set-Alias grep rg` (falls back to `findstr`)

> [!NOTE]
> Whenever you explicitly need POSIX/GNU `grep` on macOS or Linux (for example, in legacy one-liners requiring GNU-specific flags), bypass the alias with `command grep ...`.

### Common search patterns

| Command | Action |
| :--- | :--- |
| `rg "pattern"` *(or `grep "pattern"`)* | Recursively search the current directory, automatically skipping `.gitignore` and hidden files |
| `rg -i "pattern"` / `rg -S "pattern"` | Case-insensitive search / smart-case search (case-sensitive only if pattern has uppercase) |
| `rg -F "exact.text"` | Fixed-string (literal) search without escaping regex metacharacters |
| `rg -t py "pattern"` | Restrict search to a file type (e.g. `py`, `cpp`, `md`, `lua`, `ts`; run `rg --type-list` for all) |
| `rg -g "*.fish" "pattern"` | Filter files with a glob pattern (prefix with `!` to exclude, e.g. `-g '!*.lock'`) |
| `rg --hidden "pattern"` / `rg -uu "pattern"` | Include dotfiles (`--hidden`) or also search `.gitignore`d files (`-uu`) |
| `rg -C 3 "pattern"` | Show 3 lines of context before and after each match (`-A` after, `-B` before) |
| `rg -l "pattern"` | Print matching file paths only |
| `rg -v "pattern"` | Invert match (print non-matching lines; works in pipelines just like `grep -v`) |
| `rg -o '"name":"[^"]*"'` | Print only the matched substring (useful in `curl` / JSON pipelines) |

---

## Bottom

`bottom` (`btm`) is a cross-platform graphical system and process monitor TUI that **replaces `top`** across all shell configurations in this repo:

- **Fish** ([config.fish](../config/fish/config.fish)): `alias top btm` (when `btm` is installed)
- **Zsh** ([.zshrc](../config/zsh/.zshrc)): `alias top="btm"` (when `btm` is installed)
- **PowerShell** ([user_profile.ps1](../config/powershell/user_profile.ps1)): `Set-Alias top btm` (when `btm` is installed)

> [!NOTE]
> Use `command top` on macOS or Linux whenever you need the traditional system `top`.

### Common launch options

| Command | Action |
| :--- | :--- |
| `btm` *(or `top`)* | Launch the default multi-widget dashboard (CPU, memory, network, disk, temperatures, processes) |
| `btm -b` *(or `--basic`)* | Launch in compact, `htop`-style mode without graphs |
| `btm -g` *(or `--group_processes`)* | Group processes with the same name by default |
| `btm -T` *(or `--tree`)* | Display processes in tree mode by default |
| `btm --battery` | Include the battery widget on laptops |
| `btm --process_memory_as_value` | Show process memory usage in bytes (MB/GB) instead of percentages |

### Keybindings inside `btm`

| Shortcut | Action |
| :--- | :--- |
| <kbd>?</kbd> | Open the built-in help menu |
| <kbd>q</kbd> / <kbd>Ctrl</kbd> + <kbd>c</kbd> | Quit `bottom` |
| <kbd>Shift</kbd> + <kbd>h</kbd> / <kbd>j</kbd> / <kbd>k</kbd> / <kbd>l</kbd> *(or arrows)* | Move focus between widgets |
| <kbd>e</kbd> | Toggle expand / fullscreen on the focused widget |
| <kbd>/</kbd> | Filter processes (supports regex and case-sensitivity toggles) |
| <kbd>c</kbd> / <kbd>m</kbd> / <kbd>p</kbd> | Sort processes by CPU / Memory / PID |
| <kbd>t</kbd> / <kbd>Tab</kbd> | Toggle process tree view / process grouping |
| <kbd>d</kbd><kbd>d</kbd> | Kill the selected process (opens signal menu on Unix) |
| <kbd>f</kbd> | Freeze / unfreeze live updates |
| <kbd>+</kbd> / <kbd>-</kbd> / <kbd>=</kbd> | Zoom graph time range in / out / reset |

---

## Procs

`procs` is a modern, colored process viewer written in Rust that **replaces `ps`** across all shell configurations in this repo:

- **Fish** ([config.fish](../config/fish/config.fish)): `alias ps procs` (when `procs` is installed)
- **Zsh** ([.zshrc](../config/zsh/.zshrc)): `alias ps="procs"` (when `procs` is installed)
- **PowerShell** ([user_profile.ps1](../config/powershell/user_profile.ps1)): `Set-Alias -Name ps -Value procs -Option AllScope -Force` (when `procs` is installed)

> [!NOTE]
> Use `command ps ...` on macOS/Linux (or `Get-Process` in PowerShell) whenever you need the native `ps` command.

### Common usage patterns

| Command | Action |
| :--- | :--- |
| `procs` *(or `ps`)* | List all running processes with colorized columns and auto-paging |
| `procs <keyword>` | Filter processes by name, command line, user, or PID |
| `procs -t` *(or `--tree`)* | Display processes in a parent-child tree hierarchy |
| `procs -w` *(or `--watch`)* | Continuously refresh the process table (every 1s; use `-W <sec>` for custom interval) |
| `procs --sortd cpu` / `procs --sortd mem` | Sort processes descending by CPU or memory usage (`--sorta` for ascending) |
| `procs --and <k1> <k2>` / `procs --or <k1> <k2>` | Combine multiple search keywords with logical AND / OR |
| `procs --thread` | Show threads in addition to processes |
| `procs --list` | List all available column kinds for `--sorta`, `--sortd`, `--insert`, and `--only` |

---

## Navi

`navi` is an interactive command-line cheatsheet tool powered by `fzf` that lets you browse, fill in parameterized commands, and insert them straight into your prompt.

### Shell widget & cheatsheet setup

- **Fish** ([config.fish](../config/fish/config.fish)): loads `navi widget fish | source` in interactive sessions, binding <kbd>Ctrl</kbd> + <kbd>g</kbd> to `_navi_smart_replace`.
- **Zsh** ([.zshrc](../config/zsh/.zshrc)): loads `eval "$(navi widget zsh)"`, binding <kbd>Ctrl</kbd> + <kbd>g</kbd> to `_navi_widget`.
- **Default cheatsheet repository:** [`denisidoro/cheats`](https://github.com/denisidoro/cheats), installed into `~/.local/share/navi/cheats/denisidoro__cheats`:

```bash
# Import the denisidoro/cheats repository
navi repo add denisidoro/cheats

# Update imported cheatsheets later
git -C "$(navi info cheats-path)/denisidoro__cheats" pull
```

> [!TIP]
> Type a partial command or topic in Fish/Zsh (for example, `docker` or `git rebase`) and press <kbd>Ctrl</kbd> + <kbd>g</kbd> - `navi` pre-filters matching snippets and inserts the completed command directly onto your command line without executing it prematurely.

### Common commands

| Command | Action |
| :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>g</kbd> *(Fish & Zsh)* | Open the `navi` shell widget and insert the chosen command into the current prompt |
| `navi` | Launch interactive cheatsheet browser and execute the selected command |
| `navi --print` | Print the chosen command to stdout instead of executing it |
| `navi --query "<term>"` | Open `navi` pre-filtered by `<term>` (add `--best-match` to auto-select the top hit) |
| `navi --cheatsh <cmd>` | Search remote cheatsheets for `<cmd>` from `cheat.sh` |
| `navi --tldr <cmd>` | Search remote cheatsheets for `<cmd>` from `tldr-pages` |
| `navi repo browse` | Browse and import additional featured cheatsheet repositories |
| `navi info cheats-path` | Print the local directory where `.cheat` repositories are stored |

---

## Custom CLI utilities

These helpers are autoloaded Fish functions under [config/fish/functions/](../config/fish/functions/).

### Source code snapshots (`cap`)

Renders a syntax-highlighted PNG screenshot of a source file using `silicon` (Dracula theme, Hack Nerd Font Mono, window title set to the filename) and saves the output next to the input file as `<file>.png`.

```fish
cap <file_name> [extra_silicon_flags]
```

**Examples:**

```fish
# Export main.cpp to main.png with default styling
cap main.cpp

# Override theme or highlight specific lines
cap main.cpp --theme Nord --highlight-lines "10-15"
```

### Markdown / Quarto workflow (`md` & `quarto`)

`md` ([md.fish](../config/fish/functions/md.fish), with completions in [completions/md.fish](../config/fish/completions/md.fish)) scaffolds a new `.md` (or `.qmd`) file with a Quarto PDF (`xelatex`) YAML frontmatter and launches an instant (`< 1s`) **Typst + Evince** live PDF preview (no browser required; replaces the legacy `pandoc` + `watchexec` pipeline). Final XeLaTeX PDF builds run directly with `quarto render`.

| Command | Action |
| :--- | :--- |
| `md <file.md>` | Create `<file.md>` with Quarto PDF YAML frontmatter without opening an editor (add `-f` / `--force` to overwrite) |
| `md preview <file.md>` *(alias: `md p`)* | Instant (`< 1s`) live PDF preview via Quarto **Typst** (`--to typst --no-browser`) opened in `evince`; automatically closes `evince` on `Ctrl+C` |
| `md preview <file.md> --html` | Fallback HTML + KaTeX live preview in browser (auto-cleans temp `.html` / `*_files/` on `Ctrl+C`; add `--keep` to retain them) |
| `quarto render <file.md>` | Compile final publication-ready PDF using the file's YAML frontmatter (`xelatex`) |
| `quarto render <file.md> --to html --embed-resources` | Build a standalone, self-contained HTML file |

**Default YAML frontmatter generated by `md <file.md>`:**

```yaml
---
title: ""
author: ""
date: "2026-12-31"
format:
  pdf:
    pdf-engine: xelatex
    toc: true
    toc-depth: 3
    number-sections: true
    geometry:
      - margin=1in
    colorlinks: true
    fontsize: 10.5pt
execute:
  warning: false
  message: false
---
```

**Examples:**

```fish
# 1. Create main.md with YAML frontmatter (without opening an editor)
md main.md

# 2. Instant (<1s) Typst PDF live preview in Evince (LaTeX math is auto-translated by Pandoc)
md preview main.md

# 3. Compile final XeLaTeX PDF directly with Quarto
quarto render main.md
```

> [!NOTE]
> - You can keep writing standard LaTeX math (`$...$` and `$$...$$`); Quarto/Pandoc automatically translates it to Typst during `md preview`. For documents relying on custom LaTeX macros/packages, pass `--html` for KaTeX preview or run `quarto render <file.md>` directly.
> - Ensure `quarto`, `evince` (Linux), and a TeX engine (`texlive-xetex` on Linux or `basictex` on macOS) are installed (see [download.md](./download.md#ubuntu--debian-linux)).

### Network & VPN diagnostics (`ipmac`)

Displays your Wi-Fi interface's permanent and virtual MAC addresses, LAN IP, real public IP, and active WireGuard VPN IP (Linux `nmcli`).

```fish
ipmac
```

### Other shell helpers (`conda`, `hermes`, `rscode`)

| Command | Source | Action |
| :--- | :--- | :--- |
| `conda` | [conda.fish](../config/fish/functions/conda.fish) | Lazy-loads Miniconda (`$CONDA_ROOT` or `~/miniconda3`) on first invocation to keep Fish startup fast |
| `hermes` | [hermes.fish](../config/fish/functions/hermes.fish) | Starts `npx 9router` on `localhost:20128` if not running, executes `hermes`, and shuts down `9router` on exit |
| `rscode` | [rscode.fish](../config/fish/functions/rscode.fish) | Launches `~/.local/bin/rscode.AppImage` detached in the background |

---

## Secrets & environment variables

API keys and tokens are kept **outside** the Git repository in `~/.config/secrets.env` (using the tracked [secrets.env.example](../secrets.env.example) template) so dotfiles can be pushed safely to public repositories.

### 1. First-time setup

```bash
cp ~/Documents/dotfiles/secrets.env.example ~/.config/secrets.env
chmod 600 ~/.config/secrets.env
nvim ~/.config/secrets.env
```

Replace the placeholder values with your real tokens. `chmod 600` restricts read/write access to your user account only.

### 2. Automatic loading on every run

You do not need to export variables manually on every startup:

- **Fish shell** ([config.fish](../config/fish/config.fish)): automatically sources `~/.config/secrets.env` whenever a new Fish session starts.
- **Zsh** ([.zshrc](../config/zsh/.zshrc)): automatically sources `~/.config/secrets.env` whenever a new Zsh session starts.
- **Zed MCP (`context_servers`)** ([settings.json](../config/zed/settings.json)): loads `~/.config/secrets.env` via `sh -c` before executing each MCP server (`github`, `notion`), so tokens work even when Zed is launched from a desktop launcher or dock.

### 3. Adding and exporting new API keys

#### Permanent (recommended - auto-loaded on every run)

Add an `export` line to `~/.config/secrets.env` (always use `export KEY="value"` syntax so it works identically in POSIX `sh`, Fish, Zsh, and Zed):

```bash
echo 'export NEW_SERVICE_API_KEY="your_secret_value"' >> ~/.config/secrets.env
```

Reload immediately in your currently open terminal without restarting:

```bash
# Fish or Zsh
source ~/.config/secrets.env
```

*(For Zed, restart the MCP server from the Agent panel or reload Zed after updating `~/.config/secrets.env`.)*

#### Temporary (current terminal session only)

| Shell | Command |
| :--- | :--- |
| **Fish** | `set -gx MY_API_KEY "your_secret_value"` *(or `export MY_API_KEY="your_secret_value"`)* |
| **Zsh / Bash** | `export MY_API_KEY="your_secret_value"` |
| **PowerShell** | `$env:MY_API_KEY = "your_secret_value"` |

### 4. Using a secret in a new Zed MCP server

Reference the variable inside [config/zed/settings.json](../config/zed/settings.json) without hardcoding the key:

```json
"context_servers": {
  "my-mcp-server": {
    "command": "sh",
    "args": [
      "-c",
      ". \"$HOME/.config/secrets.env\" && exec npx -y @scope/my-mcp-server"
    ]
  }
}
```

### 5. Verifying loaded variables safely

Check whether a variable is loaded without printing the secret to your screen:

```fish
# Fish
set -q GITHUB_PERSONAL_ACCESS_TOKEN; and echo "Loaded"; or echo "Missing"
set -q NOTION_TOKEN; and echo "Loaded"; or echo "Missing"
```

```bash
# Zsh / Bash
[ -n "$GITHUB_PERSONAL_ACCESS_TOKEN" ] && echo "Loaded" || echo "Missing"
[ -n "$NOTION_TOKEN" ] && echo "Loaded" || echo "Missing"
```

---

## Service integrations setup

Follow the three guides below to connect **GitHub**, **Notion**, and **Google Drive** for seamless CLI, editor (Zed), and AI agent workflows. Ensure the prerequisite tools (`git`, `gh`, `node`/`npx`, `rclone`) are installed first (see [download.md](./download.md)).

### GitHub configuration

This setup configures Git authentication for pushing code, global Git ignore rules, and a Personal Access Token (PAT) for the GitHub MCP server.

#### Step 1: Configure Git identity & SSH / CLI authentication

1. Set your global Git identity:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   git config --global init.defaultBranch main
   ```
2. Authenticate using **GitHub CLI** (recommended - handles SSH or HTTPS automatically):
   ```bash
   gh auth login
   ```
   Choose **GitHub.com** → **SSH** (or HTTPS) → **Login with a web browser** and follow the prompt.
3. *(Alternative: Manual SSH key)* Generate an Ed25519 key and register it on GitHub:
   ```bash
   ssh-keygen -t ed25519 -C "you@example.com"
   eval "$(ssh-agent -s)"
   ssh-add ~/.ssh/id_ed25519
   cat ~/.ssh/id_ed25519.pub
   ```
   Paste the public key into **GitHub → Settings → SSH and GPG keys → New SSH key**.

> [!TIP]
> Stowing `config/git` links [config/git/ignore](../config/git/ignore) to `~/.config/git/ignore`, which globally ignores `.agents/` and `/skills/` so local agent files are never committed accidentally.

#### Step 2: Create a GitHub personal access token (PAT) for MCP

1. Open **GitHub → Settings → Developer settings → Personal access tokens**:
   - **Fine-grained token (recommended):** Click **Generate new token**, select the repositories you want the agent to access, and grant the minimum required repository permissions:
     - **Metadata:** Read-only
     - **Contents:** Read and write
     - **Issues:** Read and write
     - **Pull requests:** Read and write
   - **Classic token (alternative):** Click **Generate new token (classic)** and enable the `repo` scope (plus `read:org` if working with organization repositories).
2. Copy the generated token immediately (it is shown only once).

#### Step 3: Save the token & connect Zed MCP

1. Add the token to `~/.config/secrets.env`:
   ```bash
   export GITHUB_PERSONAL_ACCESS_TOKEN="github_pat_or_ghp_your_token_here"
   ```
2. Reload your shell (`source ~/.config/secrets.env`).
3. In [config/zed/settings.json](../config/zed/settings.json), the `github` context server is preconfigured to load `~/.config/secrets.env` and start `@modelcontextprotocol/server-github` automatically via `npx`. Restart Zed (or restart MCP servers in the Agent Panel) to apply.

#### Step 4: Verify GitHub setup

```bash
# Verify GitHub CLI & SSH authentication
gh auth status
ssh -T git@github.com

# Verify MCP token is exported (without printing the secret)
[ -n "$GITHUB_PERSONAL_ACCESS_TOKEN" ] && echo "GitHub PAT: Loaded" || echo "GitHub PAT: Missing"
```

---

### Notion configuration

This setup creates an Internal Integration for local MCP access (Zed and CLI agents), shares the target pages/databases properly, and optionally structures a 3-database academic workspace.

#### Step 1: Create a Notion internal integration

1. Go to [notion.so/profile/integrations](https://www.notion.so/profile/integrations) and click **+ New integration**.
2. Fill in the basic settings:
   - **Name:** e.g. `Dotfiles MCP Agent`
   - **Associated workspace:** Select your target Notion workspace
   - **Type:** `Internal`
3. Under **Capabilities**, enable:
   - **Content Capabilities:** `Read content`, `Update content`, `Insert content`
   - **Comment Capabilities** *(optional)*: `Read comments`, `Insert comments`
   - **User Capabilities** *(optional)*: `Read user information without email addresses`
4. Click **Save**, then reveal and copy the **Internal Integration Secret** (starts with `ntn_...`).

#### Step 2: Save the token to `~/.config/secrets.env`

1. Open `~/.config/secrets.env` and set `NOTION_TOKEN`:
   ```bash
   export NOTION_TOKEN="ntn_your_notion_integration_secret_here"
   ```
2. Reload your shell:
   ```bash
   source ~/.config/secrets.env
   ```

#### Step 3: Connect the integration to your Notion pages & databases

> [!IMPORTANT]
> **Do not skip this step.** Notion internal integrations have zero workspace access by default. If you do not connect the integration to a page or database, every MCP query will return `404 object_not_found` or empty results.

1. Open your top-level hub page in Notion (for example, your `hcmus-docs` home page). Sharing a parent page automatically grants access to all child pages and child databases nested inside it.
2. Click the **`...`** menu in the top-right corner of the page.
3. Hover over **Connections** → search for your integration name (`Dotfiles MCP Agent`) → click **Confirm**.

#### Step 4: Configure the Notion MCP server

- **Zed** ([config/zed/settings.json](../config/zed/settings.json)): Preconfigured to run `@notionhq/notion-mcp-server@2.6.2` (version-pinned for stability) using `NOTION_TOKEN` directly from `~/.config/secrets.env`. Restart Zed or reconnect the `notion` MCP server in the Agent Panel.
- **Antigravity / Hosted Notion MCP:** If using the built-in Notion plugin (`notion_notion`), complete the browser OAuth authorization when prompted and select the pages/databases you want accessible.

#### Step 5: Optional - academic database schema (for `hcmus-report-workflow`)

If you adopt the 3-way academic workflow ([hcmus-report-workflow](../config/agents-skills/hcmus-report-workflow/SKILL.md)), create a hub page containing three linked databases:

| Database | Required Properties | Purpose |
| :--- | :--- | :--- |
| **Courses** | `Name` (Title), `Slug` (Text), `Code` (Text), `Semester` (Select), `Status` (Select) | Master course index; `Slug` must match the Git directory and Google Drive folder 1:1 |
| **Weekly Notes** | `Title` (Title), `Course` (Relation → Courses), `Course Slug` (Rollup), `Week` (Number), `Type` (Select), `Date` (Date), `Synced` (Checkbox) | Raw in-class notes, instructor emphasis, and open questions; marked `Synced` after merging into `lecture-notes/main.md` |
| **Tasks & Deliverables** | `Task` (Title), `Course` (Relation → Courses), `Course Slug` (Rollup), `Type` (Select), `Due` (Date), `Status` (Status), `Drive Export` (Text / URL) | Tracks labs, reports, and exams along with their exported Google Drive paths |

To get a page or database ID, copy its Notion link (`https://www.notion.so/<workspace>/<Title>-<32-char-id>?v=...`) and extract the 32-character UUID, then update the pinned IDs in `config/agents-skills/hcmus-report-workflow/SKILL.md` for your own workspace.

#### Step 6: Verify Notion setup

Test your token directly against the Notion API (prints your integration bot name without exposing the token):

```bash
source ~/.config/secrets.env && \
curl -sS https://api.notion.com/v1/users/me \
  -H "Authorization: Bearer $NOTION_TOKEN" \
  -H "Notion-Version: 2022-06-28" | grep -o '"name":"[^"]*"'
```

If it outputs `"name":"Dotfiles MCP Agent"` (your integration name), the token is valid. Then confirm the `notion` MCP server shows connected in Zed and can fetch a shared page.

---

### Google Drive configuration

This repository uses **`rclone`** as the primary Google Drive engine for downloading slide decks and uploading compiled PDFs/reports.

> [!TIP]
> **Why `rclone` over shared-OAuth Drive CLIs?**
> `rclone` supports concurrent multi-file transfers (`--transfers`), delta copies, and your own Google Cloud OAuth credentials - avoiding the `403 rateLimitExceeded` errors frequently triggered by shared OAuth quotas during batch slide downloads.

#### Step 1: Configure the `gdrive:` remote with `rclone`

Ensure `rclone` is installed (see [download.md](./download.md)), then run:

```bash
rclone config
```

Follow the interactive prompts:

| Prompt | Recommended Input | Notes |
| :--- | :--- | :--- |
| `e/n/d/r/c/s/q>` | `n` | Create a new remote |
| `name>` | `gdrive` | Must be named `gdrive` to match `hcmus-report-workflow` (`gdrive:hcmus-docs/...`) |
| `Storage>` | `drive` | Google Drive backend |
| `client_id>` | *(Enter or custom ID)* | Press Enter for default, or paste your own Google Cloud OAuth Client ID (see Step 2) |
| `client_secret>` | *(Enter or custom secret)* | Press Enter for default, or paste your Client Secret |
| `scope>` | `1` | Full access to all files, excluding Application Data Folder |
| `service_account_file>` | *(Enter)* | Leave empty for personal OAuth |
| `Edit advanced config?` | `n` | Default settings are optimal |
| `Use web browser to automatically authenticate?` | `y` | Opens browser to sign in with Google and grant permission |
| `Configure this as a Shared Drive (Team Drive)?` | `n` | Choose `y` only if targeting a Google Workspace Shared Drive |
| `Keep this "gdrive" remote?` | `y` | Save remote, then enter `q` to exit |

Restrict permissions on the generated `rclone.conf` (it stores OAuth refresh tokens and must **never** be committed to Git):

```bash
chmod 600 ~/.config/rclone/rclone.conf
```

#### Step 2: Optional - create a custom Google Cloud OAuth Client ID (recommended for heavy transfers)

Using your own Google Cloud OAuth client eliminates shared-app throttling and dramatically improves reliability:

1. Open [console.cloud.google.com](https://console.cloud.google.com/) and create a new project (e.g., `rclone-gdrive`).
2. Go to **APIs & Services → Library**, search for **Google Drive API**, and click **Enable**.
3. Go to **APIs & Services → OAuth consent screen**:
   - Choose **External** (or **Internal** for Workspace accounts) and enter an app name and your email.
   - Under **Audience / Test users**, add your own Google email address.
4. Go to **APIs & Services → Credentials → + Create Credentials → OAuth client ID**:
   - Set **Application type** to **Desktop app** and click **Create**.
   - Copy the generated **Client ID** and **Client Secret**.
5. Run `rclone config` → `e` (Edit `gdrive`) → paste your `client_id` and `client_secret`, then re-authorize in the browser.

#### Step 3: Organize folders with the 1:1 course slug convention

Mirror your local Git repository directory names under `gdrive:hcmus-docs/` so scripts and skills work without directory scanning:

```text
gdrive:hcmus-docs/
└── <course-name>/
    ├── slides/          # Raw lecture PDFs/PPTX (kept out of Git)
    ├── lecture-notes/   # Compiled main.pdf synced from Git
    └── exports/         # Final report PDFs and standalone figures
```

Common `rclone` commands:

```bash
# List course folders on Google Drive
rclone lsd gdrive:hcmus-docs

# Pull raw slides into a temporary scratch directory (outside Git)
rclone copy "gdrive:hcmus-docs/<course-name>/slides" "/tmp/<course-name>/slides" --transfers 4

# Upload compiled lecture notes PDF to Google Drive
rclone copy "<course-name>/lecture-notes/main.pdf" "gdrive:hcmus-docs/<course-name>/lecture-notes/"

# Preview changes without transferring anything
rclone copy --dry-run "<source>" "<destination>"
```

#### Step 4: Verify Google Drive setup

```bash
# 1. Confirm the remote name is registered
rclone listremotes

# 2. Verify OAuth token and check Drive quota
rclone about gdrive:

# 3. List top-level folders
rclone lsd gdrive:
```

---

## AI agent skills & academic sync workflow

Reusable AI agent skills live in [config/agents-skills/](../config/agents-skills/) and are synchronized automatically by [scripts/install-macos-linux.sh](../scripts/install-macos-linux.sh).

### How skills are installed

Running `./scripts/install-macos-linux.sh` **hardlinks** every file under `config/agents-skills/` into both global agent skill directories:

- `~/.agents/skills/` (Zed / general agent runners)
- `~/.gemini/config/skills/` (Gemini / Antigravity CLI)

> [!NOTE]
> **Why hardlinks instead of symlinks?**
> Agent file-reading security hooks may block symlinks whose target resolves outside the allowed directory tree. Hardlinks share the same inode with `config/agents-skills/` (so edits stay in sync) while appearing as regular files inside each target directory.
>
> If you add a new skill or replace a skill file with an editor that breaks hardlinks (via atomic save), re-run the `agents-skills` sync block in `./scripts/install-macos-linux.sh` to re-link both destinations.

### Included skills

| Skill | Source | Responsibility |
| :--- | :--- | :--- |
| **`academic-markdown-authoring`** | [SKILL.md](../config/agents-skills/academic-markdown-authoring/SKILL.md) | Enforces Pandoc/XeLaTeX-compatible spacing, English kebab-case heading IDs (`{#sec-...}`), externalized diagram assets under `assets/`, strict LaTeX math, and formal academic prose |
| **`hcmus-report-workflow`** | [SKILL.md](../config/agents-skills/hcmus-report-workflow/SKILL.md) | Standardizes 3-way synchronization across **GitHub** (`hcmus-docs`), **Google Drive** (`gdrive:hcmus-docs`), and **Notion** (`Courses`, `Weekly Notes`, `Tasks & Deliverables`) using a 1:1 `<course-name>` slug |

### End-to-end 3-way sync overview

```text
Google Drive (gdrive:hcmus-docs/<course>/slides)  ──[rclone + pdftotext]──┐
                                                                          ├──► Synthesize main.md
Notion (Weekly Notes where Synced = false)        ──[Notion MCP]──────────┘     (academic-markdown-authoring)
                                                                                       │
                                                                               [pandoc + xelatex]
                                                                                       ▼
GitHub (hcmus-docs/<course>/lecture-notes/main.{md,pdf})  ◄─── Commit source & PDF ────┤
Google Drive (gdrive:hcmus-docs/<course>/lecture-notes/)  ◄─── rclone copy main.pdf ───┤
Notion (Weekly Notes → Synced = true; Tasks → Done)       ◄─── Notion MCP update ──────┘
```

**Core hygiene rules:**
- **Keep raw binaries out of Git:** Raw lecture slides, textbooks, datasets, and LaTeX auxiliary files (`.aux`, `.log`, `.out`, `.toc`, `.fls`, `.fdb_latexmk`, `.synctex.gz`) stay in Google Drive or local scratch folders and are excluded via `.gitignore`.
- **1:1 naming everywhere:** Use the exact same lowercase `kebab-case` `<course-name>` slug across the local Git directory, Google Drive folder, and Notion `Courses.Slug` property.

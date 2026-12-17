# Workflow & Keybindings reference

A concise reference for the keyboard shortcuts, navigation patterns, and custom CLI utilities configured in this dotfiles repository for macOS and Linux.

> [!NOTE]
> **Notation conventions:**
> - <kbd>Ctrl</kbd> + <kbd>t</kbd> <kbd>c</kbd> means press <kbd>Ctrl</kbd> + <kbd>t</kbd>, release both keys, then press <kbd>c</kbd>.
> - In Tmux, the prefix key is remapped from <kbd>Ctrl</kbd> + <kbd>b</kbd> to <kbd>Ctrl</kbd> + <kbd>t</kbd> (`<Prefix>`).
> - In Neovim, the leader key is <kbd>Space</kbd> (`<Leader>`).

## Contents

- [Fish Shell](#fish-shell)
- [Tmux](#tmux)
- [Neovim](#neovim)
- [Custom CLI utilities](#custom-cli-utilities)

## Fish shell

Interactive fuzzy finding is powered by `fzf`, with reverse layout, inline status, and multi-select enabled by default.

| Shortcut | Action | Notes |
| :--- | :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>o</kbd> | Fuzzy-find files in the current directory | Composable mid-command with tools such as `nvim`, `cd`, or `mv` |
| <kbd>Ctrl</kbd> + <kbd>r</kbd> | Fuzzy-search command history | Inserts the selected command into the prompt |
| <kbd>Ctrl</kbd> + <kbd>d</kbd> / <kbd>Ctrl</kbd> + <kbd>u</kbd> | Page down / up inside `fzf` | Navigates long result lists quickly |
| <kbd>Alt</kbd> + <kbd>j</kbd> / <kbd>Alt</kbd> + <kbd>k</kbd> | Scroll the `fzf` preview pane down / up | Useful when inspecting files before opening |

## Tmux

All bindings below use `<Prefix>` = <kbd>Ctrl</kbd> + <kbd>t</kbd> (configured in [tmux.conf](../config/tmux/tmux.conf)).

### Window management

| Shortcut | Action |
| :--- | :--- |
| `<Prefix>` <kbd>c</kbd> | Create a new window |
| `<Prefix>` <kbd>p</kbd> | Switch to the previous window |
| `<Prefix>` <kbd>n</kbd> | Switch to the next window |
| `<Prefix>` <kbd>0</kbd>–<kbd>9</kbd> | Jump directly to a window by its index |
| <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>←</kbd> / <kbd>→</kbd> | Reorder the current window left or right |

### Pane management

| Shortcut | Action |
| :--- | :--- |
| `<Prefix>` <kbd>\|</kbd> | Split pane vertically (side by side) |
| `<Prefix>` <kbd>-</kbd> | Split pane horizontally (top and bottom) |
| `<Prefix>` <kbd>h</kbd> / <kbd>j</kbd> / <kbd>k</kbd> / <kbd>l</kbd> | Move focus to the left / down / up / right pane |
| `<Prefix>` <kbd>e</kbd> | Close all panes except the active pane |
| `<Prefix>` <kbd>r</kbd> | Reload `tmux.conf` without restarting Tmux |

## Neovim

Keybindings below are configured for **Normal** mode unless otherwise noted (see [keymaps.lua](../config/nvim/lua/config/keymaps.lua) and [options.lua](../config/nvim/lua/config/options.lua)).

### Windows & Tabs

| Shortcut | Action |
| :--- | :--- |
| <kbd>s</kbd><kbd>s</kbd> | Split window horizontally |
| <kbd>s</kbd><kbd>v</kbd> | Split window vertically |
| <kbd>s</kbd><kbd>h</kbd> / <kbd>s</kbd><kbd>j</kbd> / <kbd>s</kbd><kbd>k</kbd> / <kbd>s</kbd><kbd>l</kbd> | Move focus to the left / down / up / right split |
| <kbd>t</kbd><kbd>e</kbd> | Open a new tab (`:tabedit`) |
| <kbd>Tab</kbd> / <kbd>Shift</kbd> + <kbd>Tab</kbd> | Cycle to the next / previous tab |

> [!TIP]
> After creating a split (`ss` or `sv`) or a new tab (`te`), press <kbd>Space</kbd> <kbd>f</kbd><kbd>f</kbd> to immediately locate and open a file in that viewport.

### File & Content search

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

### Completion & Line navigation

| Shortcut | Mode | Action |
| :--- | :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>n</kbd> | Insert | Select the next item in the completion menu |
| <kbd>Ctrl</kbd> + <kbd>p</kbd> | Insert | Select the previous item in the completion menu |
| <kbd>0</kbd> | Normal | Jump to the beginning of the current line |
| <kbd>$</kbd> (<kbd>Shift</kbd> + <kbd>4</kbd>) | Normal | Jump to the end of the current line |
| <kbd>gg</kbd> | Normal | Jump to the beginning of the file |
| <kbd>Shift</kbd> + <kbd>g</kbd> | Normal | Jump to the end of the file |

## Custom CLI utilities

These helpers are defined as autoloaded Fish functions under [config/fish/functions/](../config/fish/functions/).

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

### Live Markdown-to-PDF preview (`md`)

Compiles a Markdown document to PDF via `pandoc` + `xelatex` (3 cm margins, Arial font), opens the generated PDF in `evince`, and watches the file with `watchexec` to recompile and refresh the preview automatically on every save.

```fish
md <file.md> [extra_pandoc_flags]
```

**Example:**

```fish
# Build report.pdf and keep it synced on save
md report.md
```

Press <kbd>Ctrl</kbd> + <kbd>c</kbd> in the terminal to stop watching and automatically close the preview window.

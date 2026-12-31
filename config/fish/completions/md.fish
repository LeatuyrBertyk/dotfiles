# Fish completions for `md`

set -l __md_subcmds preview p help

complete -c md -n "not __fish_seen_subcommand_from $__md_subcmds" -a "preview" -d "Instant (<1s) live preview via Quarto Typst + Evince"
complete -c md -n "not __fish_seen_subcommand_from $__md_subcmds" -a "help" -d "Show usage help"
complete -c md -n "not __fish_seen_subcommand_from $__md_subcmds" -s f -l force -d "Overwrite existing file"

complete -c md -n "__fish_seen_subcommand_from preview p" -l html -d "Preview in browser via HTML + KaTeX instead"
complete -c md -n "__fish_seen_subcommand_from preview p" -l keep -d "With --html, keep generated .html and *_files/"

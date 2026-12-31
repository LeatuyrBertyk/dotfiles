function md --description "Create a Quarto Markdown file or launch instant (<1s) Typst+Evince live preview"
    if test (count $argv) -lt 1
        __md_usage
        return 1
    end

    set -l subcmd "$argv[1]"
    set -l rest
    if test (count $argv) -gt 1
        set rest $argv[2..-1]
    end

    switch "$subcmd"
        case -h --help help
            __md_usage
            return 0
        case preview p
            __md_preview $rest
            return $status
        case '-*'
            echo "Error: Unknown option '$subcmd'."
            echo ""
            __md_usage
            return 1
        case '*'
            __md_create $argv
            return $status
    end
end

function __md_usage
    echo "Usage:"
    echo "  md <file.md> [-f | --force]              Create a .md file with Quarto PDF YAML header"
    echo "  md preview <file.md> [--html] [flags]    Instant (<1s) live preview via Quarto Typst + Evince"
    echo ""
    echo "Build final PDF directly with Quarto:"
    echo "  quarto render <file.md>"
end

function __md_create
    argparse -n md 'h/help' 'f/force' -- $argv
    or return 1

    if set -q _flag_help; or test (count $argv) -lt 1
        __md_usage
        if set -q _flag_help
            return 0
        else
            return 1
        end
    end

    set -l target "$argv[1]"
    if not string match -qr '\.(md|qmd)$' -- "$target"
        set target "$target.md"
    end

    if test -e "$target"; and not set -q _flag_force
        echo "Error: '$target' already exists."
        echo "  Preview (<1s): md preview $target"
        echo "  Build PDF:     quarto render $target"
        echo "  Overwrite:     md $target --force"
        return 1
    end

    set -l parent_dir (path dirname -- "$target")
    if test -n "$parent_dir"; and test "$parent_dir" != "."
        mkdir -p -- "$parent_dir"
        or return 1
    end

    set -l doc_date (date +%Y-%m-%d)

    printf '%s\n' \
        "---" \
        "title: \"\"" \
        "author: \"\"" \
        "date: \"$doc_date\"" \
        "format:" \
        "  pdf:" \
        "    pdf-engine: xelatex" \
        "    toc: true" \
        "    toc-depth: 3" \
        "    number-sections: true" \
        "    geometry:" \
        "      - margin=1in" \
        "    colorlinks: true" \
        "    fontsize: 10.5pt" \
        "execute:" \
        "  warning: false" \
        "  message: false" \
        "---" \
        "" >"$target"
    or return 1

    echo "Created $target"
end

function __md_preview
    if not type -q quarto
        echo "Error: 'quarto' is not installed or not in PATH."
        echo "Install Quarto first (see workflow/download.md)."
        return 1
    end

    argparse -n "md preview" --ignore-unknown 'h/help' 'html' 'keep' -- $argv
    or return 1

    if set -q _flag_help; or test (count $argv) -lt 1
        echo "Usage: md preview <file.md> [--html] [--keep] [extra quarto flags]"
        echo ""
        echo "  Default: Quarto Typst -> PDF (<1s) opened in Evince (no browser)."
        echo "  --html   Preview in browser via HTML + KaTeX instead (auto-cleans temp HTML on exit)."
        echo "  --keep   With --html, keep generated .html and *_files/ after exit."
        if set -q _flag_help
            return 0
        else
            return 1
        end
    end

    set -l target "$argv[1]"
    if not test -f "$target"
        echo "Error: File not found: '$target'"
        return 1
    end

    set -l file (realpath -- "$target")
    set -l extra_args
    if test (count $argv) -gt 1
        set extra_args $argv[2..-1]
    end

    # Optional HTML + KaTeX browser preview fallback
    if set -q _flag_html
        set -l quarto_args --to html -M html-math-method:katex
        if test (count $extra_args) -gt 0
            set -a quarto_args $extra_args
        end

        if set -q _flag_keep
            quarto preview "$file" $quarto_args
            return $status
        end

        set -l stem (path change-extension "" "$file")
        set -l html_out "$stem.html"
        set -l files_dir "$stem"_files
        set -l had_html 0
        set -l had_files 0
        test -e "$html_out"; and set had_html 1
        test -e "$files_dir"; and set had_files 1

        sh -c '
            had_html="$1"
            had_files="$2"
            html_out="$3"
            files_dir="$4"
            shift 4
            cleanup() {
                if [ "$had_html" = "0" ] && [ -e "$html_out" ]; then
                    rm -f "$html_out"
                fi
                if [ "$had_files" = "0" ] && [ -d "$files_dir" ]; then
                    rm -rf "$files_dir"
                fi
            }
            trap cleanup INT TERM EXIT
            "$@"
        ' _ "$had_html" "$had_files" "$html_out" "$files_dir" quarto preview "$file" $quarto_args
        return $status
    end

    # Default: Instant (<1s) Typst PDF build + Evince live reload (no browser)
    set -l pdf_out (path change-extension .pdf "$file")
    set -l typst_args --to typst -M toc:true -M number-sections:true
    # Match XeLaTeX's default Latin Modern Roman font instead of Typst's Linux Libertine
    if type -q fc-list; and fc-list : family 2>/dev/null | string match -q "*Latin Modern Roman*"
        if not string match -qr '^mainfont:' -- (cat -- "$file")
            set -a typst_args -M mainfont:"Latin Modern Roman"
        end
    end
    if test (count $extra_args) -gt 0
        set -a typst_args $extra_args
    end

    quarto render "$file" $typst_args
    or return $status

    set -l viewer ""
    if test (uname) = "Darwin"
        set viewer "open"
    else if type -q evince
        set viewer "evince"
    else if type -q xdg-open
        set viewer "xdg-open"
    end

    sh -c '
        viewer="$1"
        pdf_out="$2"
        shift 2
        viewer_pid=""
        if [ -n "$viewer" ] && [ -f "$pdf_out" ]; then
            "$viewer" "$pdf_out" >/dev/null 2>&1 &
            viewer_pid="$!"
        fi
        cleanup() {
            if [ -n "$viewer_pid" ]; then
                kill "$viewer_pid" 2>/dev/null
            fi
        }
        trap cleanup INT TERM EXIT
        "$@"
    ' _ "$viewer" "$pdf_out" quarto preview "$file" --no-browser $typst_args
end

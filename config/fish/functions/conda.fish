function conda --wraps conda --description "Lazy-load conda"
    functions -e conda
    set -l conda_root "$HOME/miniconda3"
    if set -q CONDA_ROOT
        set conda_root "$CONDA_ROOT"
    end
    eval "$conda_root/bin/conda" "shell.fish" hook $argv 2>/dev/null | source
    conda $argv
end

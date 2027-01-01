Import-Module posh-git
$omp_config = Join-Path $PSScriptRoot ".\takuya.omp.json"
oh-my-posh init pwsh --config $omp_config | Invoke-Expression

Import-Module -Name Terminal-Icons

# PSReadLine
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineOption -BellStyle None
Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar
Set-PSReadLineOption -PredictionSource History
# Set-PSReadLineOption -PredictationViewStyle ListView

# Fzf
Import-Module PSFzf
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+f' -PSReadlineChordReverseHistory 'Ctrl+r'

# Env
$env:GIT_SSH = "C:\Windows\system32\OpenSSH\ssh.exe"

# Alias
Set-Alias ll ls
Set-Alias g git
if (Get-Command rg -ErrorAction SilentlyContinue) {
  Set-Alias grep rg
} else {
  Set-Alias grep findstr
}
if (Get-Command btm -ErrorAction SilentlyContinue) {
  Set-Alias top btm
}
if (Get-Command procs -ErrorAction SilentlyContinue) {
  Set-Alias -Name ps -Value procs -Option AllScope -Force
}
Set-Alias tig 'C:\Program Files\Git\usr\bin\tig.exe'
Set-Alias less 'C:\Program Files\Git\usr\bin\less.exe'

# Paths
$env:PATH += ';.\node_modules\.bin'
$env:PATH += ';C:\Program Files (x86)\Windows Kits\10\bin\10.0.19041.0\x64'

# Utilities
function which ($command) {
  Get-Command -Name $command -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty Path -ErrorAction SilentlyContinue
}

function nvim-craftzdog {
  $prev = $env:NVIM_APPNAME
  $env:NVIM_APPNAME = "nvim-craftzdog"
  try { nvim @args } finally { $env:NVIM_APPNAME = $prev }
}

function nvim-josean {
  $prev = $env:NVIM_APPNAME
  $env:NVIM_APPNAME = "nvim-josean"
  try { nvim @args } finally { $env:NVIM_APPNAME = $prev }
}


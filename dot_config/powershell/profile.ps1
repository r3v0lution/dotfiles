# Shared PowerShell 7 profile. Machine-only settings go in ~\.config\powershell\local.ps1.

$env:EDITOR = 'nvim'

function Test-Cmd($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

# ----- Line editing: history suggestions and menu completion -----
if ($Host.Name -eq 'ConsoleHost' -and -not [Console]::IsOutputRedirected) {
    Set-PSReadLineOption -PredictionSource History -HistoryNoDuplicates
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
    Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
    Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
}

# ----- Modules -----
if (Get-Module -ListAvailable posh-git) { Import-Module posh-git }
if ((Test-Cmd fzf) -and (Get-Module -ListAvailable PSFzf)) {
    Import-Module PSFzf
    Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
}

# ----- Aliases (matching the zsh ones) -----
if (Test-Cmd eza) {
    Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
    function ls { eza --color=always --long --icons=always --no-time @args }
    function la { ls --all @args }
    function lt { eza --tree --level=2 --icons=always @args }
}
Set-Alias vim nvim
Set-Alias lg lazygit

# Git shortcuts from Oh My Zsh. gl and gp replace built-in PowerShell aliases.
Remove-Item Alias:gl, Alias:gp -Force -ErrorAction SilentlyContinue
function g     { git @args }
function gst   { git status @args }
function ga    { git add @args }
function gaa   { git add --all @args }
function gb    { git branch @args }
function gco   { git checkout @args }
function gsw   { git switch @args }
function gd    { git diff @args }
function gcmsg { git commit --message @args }
function gl    { git pull @args }
function gp    { git push @args }
function glog  { git log --oneline --decorate --graph @args }

# ----- Dotfile sync -----
function dotup { chezmoi update }

# Copy local edits into the repo, show them, then commit and push.
function dotsync {
    param([string]$Message = "Update from $env:COMPUTERNAME")
    $src = chezmoi source-path
    if ($LASTEXITCODE) { return }
    chezmoi re-add
    if ($LASTEXITCODE) { return }
    foreach ($f in "$HOME\.config\nvim\lazy-lock.json", "$HOME\.config\nvim\lazyvim.json") {
        if (Test-Path $f) { chezmoi add $f }
    }
    git -C $src add -A
    git -C $src diff --cached --quiet
    if ($LASTEXITCODE) {
        git -C $src diff --cached
        if ((Read-Host 'Commit and push these changes? Check for secrets. [y/N]') -ne 'y') { return }
        git -C $src commit -m $Message
        if ($LASTEXITCODE) { return }
    }
    git -C $src pull --rebase
    if (-not $LASTEXITCODE) { git -C $src push }
}

# ----- Prompt and directory jumping -----
if (Test-Cmd starship) {
    function Invoke-Starship-TransientFunction {
        "$([char]27)[38;5;76m$([char]0x276F)$([char]27)[0m "
    }
    Invoke-Expression (& starship init powershell | Out-String)
    Enable-TransientPrompt
}
# zoxide must come after the prompt is set up.
if (Test-Cmd zoxide) { Invoke-Expression (& zoxide init powershell | Out-String) }

# ----- Greeting: system summary on a new terminal (once per terminal, not in nested shells) -----
if ($Host.Name -eq 'ConsoleHost' -and -not [Console]::IsOutputRedirected -and -not $env:DOTFILES_GREETED -and (Test-Cmd fastfetch)) {
    $env:DOTFILES_GREETED = '1'
    fastfetch
}

if (Test-Path "$PSScriptRoot\local.ps1") { . "$PSScriptRoot\local.ps1" }

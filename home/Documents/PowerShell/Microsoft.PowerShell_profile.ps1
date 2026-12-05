# PowerShell 7 profile (Windows native)
# Managed by chezmoi — mirrors the macOS Zsh setup

# Ensure UTF-8 for Unicode prompt symbols and CLI output
[Console]::InputEncoding  = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding           = [System.Text.UTF8Encoding]::new($false)

# PSReadLine: inline autosuggestions + prefix history search (matches Zsh)
if (Get-Module -ListAvailable -Name PSReadLine) {
    Set-PSReadLineOption -BellStyle None
    Set-PSReadLineOption -EditMode Windows
    Set-PSReadLineOption -HistorySearchCursorMovesToEnd
    try {
        Set-PSReadLineOption -PredictionSource History -PredictionViewStyle InlineView
    } catch {
        # Older PSReadLine versions do not support InlineView
    }
    Set-PSReadLineKeyHandler -Key UpArrow   -Function HistorySearchBackward
    Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
}

# mise runtime manager
if (Get-Command mise -ErrorAction SilentlyContinue) {
    (& mise activate pwsh) | Out-String | Invoke-Expression
}

# Starship prompt (reads ~/.config/starship.toml)
if (Get-Command starship -ErrorAction SilentlyContinue) {
    (& starship init powershell) | Out-String | Invoke-Expression
}

# Modern CLI integrations (loaded only when installed)
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    (& zoxide init powershell) | Out-String | Invoke-Expression
}

if (Get-Command fd -ErrorAction SilentlyContinue) {
    $env:FZF_DEFAULT_COMMAND = "fd --type f --hidden --follow --exclude .git"
    $env:FZF_CTRL_T_COMMAND  = $env:FZF_DEFAULT_COMMAND
}

if (Get-Command eza -ErrorAction SilentlyContinue) {
    if (Test-Path Alias:ls) { Remove-Item Alias:ls -Force }
    function ls { eza --group-directories-first @args }
    function ll { eza -l --git --group-directories-first @args }
    function la { eza -la --git --group-directories-first @args }
    function lt { eza --tree --level=2 --group-directories-first @args }
}

if (Get-Command bat -ErrorAction SilentlyContinue) {
    if (Test-Path Alias:cat) { Remove-Item Alias:cat -Force }
    function cat { bat --paging=never @args }
}

if (Get-Command rex -ErrorAction SilentlyContinue) {
    (& rex completion powershell) | Out-String | Invoke-Expression
}

# Machine-specific local overrides (not tracked in dotfiles)
$localProfile = Join-Path $HOME ".config\powershell\local.ps1"
if (Test-Path $localProfile) {
    . $localProfile
}

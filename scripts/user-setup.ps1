# Runs once, automatically, at the daily user's first sign-in. Started by Setup.ps1. Not run by hand.
$ErrorActionPreference = 'Continue'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$S = 'C:\ProgramData\PCSetup'
Start-Transcript "$env:TEMP\pc-user-setup.log" -Append | Out-Null
Write-Host 'Finishing setup. Leave this window open.' -ForegroundColor Cyan
# the network can take a while right after sign-in
for ($i = 0; $i -lt 60 -and -not (Resolve-DnsName github.com -ErrorAction SilentlyContinue); $i++) { Start-Sleep 5 }

function Put($from, $to) {
  if (-not (Test-Path $from)) { Write-Host "missing $from"; return }
  New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
  Copy-Item $from $to -Force
}

# look, taskbar, privacy settings
Get-Content "$S\user-registry.ps1" | ForEach-Object { Invoke-Expression $_ | Out-Null }

# winget, then per-user apps
Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe -ErrorAction SilentlyContinue
foreach ($id in 'Microsoft.WindowsTerminal', 'Microsoft.PowerShell', 'Discord.Discord', 'Anthropic.Claude',
                 'JanDeDobbeleer.OhMyPosh', 'ajeetdsouza.zoxide', 'eza-community.eza', 'sharkdp.bat', 'sharkdp.fd', 'BurntSushi.ripgrep.MSVC') {
  winget install --id $id -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
}

# scoop + coreutils (the PowerShell profile points here)
if (-not (Test-Path "$HOME\scoop")) { powershell.exe -NoProfile -ExecutionPolicy Bypass -Command 'irm get.scoop.sh | iex'; $env:Path += ";$HOME\scoop\shims" }
scoop install uutils-coreutils

# terminal
$docs = [Environment]::GetFolderPath('MyDocuments')
New-Item -ItemType Directory -Force "$docs\PowerShell\Modules" | Out-Null
Copy-Item "$S\Modules\*" "$docs\PowerShell\Modules" -Recurse -Force
New-Item -ItemType Directory -Force "$docs\PowerShell" | Out-Null
(Get-Content "$S\pwsh7-profile.ps1") -replace '^Set-Alias coreutils .*', 'Set-Alias coreutils "$HOME\scoop\apps\uutils-coreutils\current\coreutils.exe"' |
  Set-Content "$docs\PowerShell\Microsoft.PowerShell_profile.ps1"
Put "$S\windows-terminal-settings.json" "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
$k = 'HKCU:\Console\%%Startup'
New-Item $k -Force | Out-Null
Set-ItemProperty $k DelegationConsole '{2EACA947-7F5F-4CFA-BA87-8F7FBEEFBE69}'
Set-ItemProperty $k DelegationTerminal '{E12CFF52-A866-4C77-9A90-F570A7AA2C6B}'

# git, VS Code, Claude
Put "$S\vscode-settings.json" "$env:APPDATA\Code\User\settings.json"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command 'irm https://claude.ai/install.ps1 | iex'
Put "$S\claude-settings.json" "$HOME\.claude\settings.json"
$bin = "$HOME\.local\bin"; $p = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($p -notlike "*$bin*") { [Environment]::SetEnvironmentVariable('Path', "$p;$bin", 'User') }

Stop-Transcript | Out-Null
Write-Host "`nSetup is finished. Log: $env:TEMP\pc-user-setup.log" -ForegroundColor Green
Read-Host 'Press Enter to close' | Out-Null

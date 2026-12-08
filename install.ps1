# One-command installer. Usage:
#   irm https://raw.githubusercontent.com/Andrew-most-likely/Window-By-Andrew/main/install.ps1 | iex
# Options: set $env:PCSETUP_ARGS first, e.g. '-DryRun' or '-KeepStore -DailyUser sam'
& {
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue'
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  $Repo = 'Andrew-most-likely/Window-By-Andrew'
  $Url  = "https://raw.githubusercontent.com/$Repo/main/install.ps1"

  $opts = @("$env:PCSETUP_ARGS" -split '\s+' | Where-Object { $_ })
  if ($opts | Where-Object { $_ -notmatch '^-?[A-Za-z0-9_]+$' }) { Write-Host 'Bad characters in PCSETUP_ARGS.' -ForegroundColor Red; return }

  $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
  if (-not $admin) {
    $cmd = "`$env:PCSETUP_ARGS='$($opts -join ' ')'; irm $Url | iex"
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-NoProfile -NoExit -ExecutionPolicy Bypass -Command `"$cmd`""
    Write-Host 'Setup continues in the new administrator window.'
    return
  }

  $dry = $opts -contains '-DryRun'
  if (-not $dry) {
    Write-Host 'This heavily changes Windows and weakens some protections. There is no undo.' -ForegroundColor Yellow
    Write-Host 'It blocks Windows Update, removes built-in apps, and RESTARTS the PC when done.' -ForegroundColor Yellow
    if ((Read-Host 'Type YES to continue') -cne 'YES') { Write-Host 'Cancelled. Nothing was changed.'; return }
  }

  # fresh folder only admins can write to, since its scripts run as admin
  $dir = Join-Path $env:ProgramData ('PCSetup-src-' + [guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory $dir | Out-Null
  icacls $dir /inheritance:r /grant '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' | Out-Null
  Write-Host 'Downloading...'
  Invoke-WebRequest "https://github.com/$Repo/archive/refs/heads/main.zip" -OutFile "$dir\src.zip" -UseBasicParsing
  Expand-Archive "$dir\src.zip" $dir
  $setup = Get-ChildItem $dir -Directory | ForEach-Object { Join-Path $_.FullName 'setup.ps1' } | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $setup) { Write-Host 'Download is missing setup.ps1.' -ForegroundColor Red; return }

  if (-not $dry) { $opts += '-AutoRestart' }
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File $setup @opts
}

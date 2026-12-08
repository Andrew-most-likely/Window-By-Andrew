# Relaunch in Windows Terminal when opened in the plain console (interactive only)
if (-not $env:WT_SESSION -and -not $env:CLAUDECODE -and -not $env:TERM_PROGRAM -and $Host.Name -eq 'ConsoleHost' -and
    [Environment]::UserInteractive -and -not [Console]::IsInputRedirected -and
    -not ([Environment]::GetCommandLineArgs() | Select-String -Quiet -Pattern '^-(c|command|f|file|e|ec|encodedcommand)$')) {
    $wt = "$HOME\scoop\apps\windows-terminal\current\wt.exe"
    if (Test-Path $wt) { Start-Process $wt -WorkingDirectory (Get-Location).Path; Stop-Process -Id $PID -Force }
}



@echo off
rem Starts setup. Asks for admin rights if needed, keeping any switches such as -DryRun.
set "SELF=%~f0"
set "ARGS=%*"
rem fltmc only works as admin. (net session fails once file sharing is off.)
fltmc >nul 2>&1
if %errorlevel% neq 0 (
  powershell -NoProfile -Command "if ($env:ARGS) { Start-Process -FilePath $env:SELF -ArgumentList $env:ARGS -Verb RunAs } else { Start-Process -FilePath $env:SELF -Verb RunAs }"
  exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1" %*
pause

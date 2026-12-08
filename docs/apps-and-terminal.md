# Apps and terminal

## Apps

| Group | Apps |
|---|---|
| Dev | Git, GitHub CLI, VS Code, PuTTY, VirtualBox, Gpg4win, Claude Code |
| Daily | Chrome, LibreOffice, VLC, Discord, Steam, Claude desktop |
| Network | Mullvad VPN |
| Shell | PowerShell 7, Windows Terminal, oh-my-posh, zoxide, eza, bat, fd, ripgrep, fzf, uutils coreutils |
| Runtimes | VC++ x64 and x86 |

The main list is `config/apps.json`. Shell tools are listed in `setup.ps1`.

## Terminal

- Windows Terminal, One Half Dark, CaskaydiaCove Nerd Font, PowerShell 7 by default.
- `Ctrl+C` copy, `Ctrl+V` paste, `Alt+Shift+D` split pane.
- oh-my-posh prompt, Terminal-Icons, history list suggestions, zoxide.
- `ls`, `cp`, `mv`, `rm` and friends are **Linux-style** (uutils). PowerShell flags will not work with them.
- `ll` is `eza -la --icons --git`. `cat` is `bat`.
- The admin account uses scoop. A plain console reopens itself in Windows Terminal.

## Editor

VS Code: telemetry off, compact layout, no status bar, no command center. No extensions.

## Browser

Chrome policies: metrics, sync, sign-in, location, ad sandbox and most AI features off. Secure DNS through Mullvad.

## Look

Dark theme, hidden desktop icons, file extensions and hidden files shown, no search box or Task View on the taskbar, "End task" on the taskbar, notifications off, clipboard history on.

# Window-By-Andrew

[![CI](https://github.com/Andrew-most-likely/Window-By-Andrew/actions/workflows/ci.yml/badge.svg)](https://github.com/Andrew-most-likely/Window-By-Andrew/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)
![Status: experimental](https://img.shields.io/badge/status-experimental-orange)

**My version of Windows 11:** the apps and custom configs I use daily. Some of it is strange, I am aware, but it's how I use Windows.

**[Visit the web page](https://andrew-most-likely.github.io/Window-By-Andrew/)**
This is my personal setup. **It's how I enjoy using Windows.**

One script turns a fresh PC into mine. It installs my apps and signs in to nothing.

## What I like about it

- **Quiet:** no ads, tips, notifications or built-in AI features nudging me.
- **Private:** telemetry and location off, encrypted DNS through Mullvad, firewall blocks for the chatty stuff.
- **Clean:** bundled apps gone, dark theme, empty desktop, bare taskbar.
- **A good terminal:** Windows Terminal and PowerShell 7, Linux-style commands, a nicer prompt.
- **Stays that way:** hourly tasks put key settings back when they drift.
- **Updates on my terms:** blocked until I switch them on.
- **Two accounts:** a standard one for daily use, admin kept separate.

**It won't suit everyone.** I trade convenience for control. Take the parts you like.

> **Warning.** This changes a lot and weakens some protections. It has **not been tested on a fresh install**. Try it in a virtual machine first. Read the scripts before running them. Use at your own risk.

**Visual version:** [https://andrew-most-likely.github.io/Window-By-Andrew](https://andrew-most-likely.github.io/Window-By-Andrew/)

## Quick start

1. On a fresh PC, install Windows updates and drivers. Setup blocks updates afterwards.
2. Sign in to an admin account (not named `daily`).
3. Open PowerShell and run:

```powershell
irm https://raw.githubusercontent.com/Andrew-most-likely/Window-By-Andrew/main/install.ps1 | iex
```

4. Approve the admin prompt, type `YES`, then a password for the new standard account.
5. The PC restarts by itself.
6. Sign in to `daily`. The rest finishes on its own.

Preview only (changes nothing):

```powershell
$env:PCSETUP_ARGS='-DryRun'; irm https://raw.githubusercontent.com/Andrew-most-likely/Window-By-Andrew/main/install.ps1 | iex
```

## Options

| Switch | Effect |
|---|---|
| `-DryRun` | List the steps. Change nothing |
| `-KeepStore` | Keep the Microsoft Store |
| `-DailyUser <name>` | Name of the standard account (default `daily`) |
| `-TimeZone <id>` | Set a time zone |
| `-MaxLockdown` | SmartScreen and clock sync off, activation services blocked, screen never off |

**Optional hardware extras** (off by default, use only what matches your PC):

| Switch | Effect |
|---|---|
| `-Asus` | ASUS telemetry services, tasks, app and firewall rules off. Keyboard light script. With `-MaxLockdown`, hotkey services deleted |
| `-Intel` | Intel analytics and connectivity extras removed, Intel helpers firewalled |
| `-Audio` | Realtek and Dolby helpers firewalled |
| `-Force` | Run again on a PC that already has it |

## Read before running

- **No** printing, file sharing, Windows notifications or Microsoft account sign-in.
- **Windows Update is blocked.** Monthly: `update-on.ps1`, update, `update-off.ps1` (in `C:\Program Files\PCTools`).
- **DNS is locked to Mullvad** encrypted DNS. Some school, work or hotel networks will fail.
- **Defender cloud protection and sample upload are turned off**, and the hosts-file warning is allowed.
- Built-in apps are removed, including Store, Calculator, Notepad, Paint and Photos.
- The hourly tasks undo manual changes to the settings they manage.
- There is **no undo script**. Setup tries to make a restore point first.

## Docs

| Page | What is in it |
|---|---|
| [How it works](docs/how-it-works.md) | Order of steps, self-healing tasks, custom logic |
| [Apps and terminal](docs/apps-and-terminal.md) | Everything installed and how the shell is set up |
| [Removed apps](docs/removed-apps.md) | Debloat list |
| [Machine registry](docs/registry-machine.md) | Every machine-wide value |
| [User registry](docs/registry-user.md) | Every per-user value |
| [Services and tasks](docs/services-and-tasks.md) | Everything disabled |
| [Firewall and hosts](docs/firewall-and-hosts.md) | Block rules and blocked domains |

## Layout

```text
install.ps1      downloads this repo and runs setup
setup.ps1        the one-run script
run-setup.cmd    double-click launcher
scripts/         registry, services, firewall, lockdown, tools
tasks/           the two hourly scheduled tasks
tools/           rebuilds the file copies inside index.html
config/          app list, removal list, shell and editor settings
docs/            reference
```

Hardware-specific steps are never run unless you ask for them.

## Project

- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)

## License

[MIT](LICENSE). No warranty. You run this at your own risk.

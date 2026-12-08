# How it works

## Order

Downloads happen first, because the lockdown blocks some of them later.

| Step | Does |
|---|---|
| 1 | Restore point |
| 2 | Admin password set to never expire. Creates the standard account |
| 3 | Apps with winget |
| 4 | WSL and VirtualMachinePlatform features |
| 5 | Admin terminal: scoop, modules, font, profiles |
| 6 | Claude Code (not signed in) |
| 7 | Stages files and user policies for the standard account |
| 8 | Removes built-in apps |
| 9 | Machine registry |
| 10 | Disables services and tasks |
| 11 | Mullvad VPN preferences (no account) |
| 12 | Lockdown scripts, hosts, encrypted DNS |
| 13 | Firewall |
| Optional | Hardware extras: `-Asus`, `-Intel`, `-Audio` |
| 14 | Hourly enforce tasks |
| 15 | Own tools into `C:\Program Files\PCTools` |
| 16 | Power plan, optional time zone |

Failures do not stop the run. They are listed at the end and logged to `%TEMP%\pc-setup.log`.

```mermaid
flowchart LR
  A[Install] --> B[Debloat] --> C[Configure] --> D[Lock down] --> E[Schedule]
  E --> F[First sign-in of standard user]
```

## Self-healing

Windows and apps like to turn settings back on. Two scheduled tasks put them back.

```mermaid
flowchart TD
  M[PrivacyEnforce-Machine<br/>SYSTEM, boot + hourly] --> EM[enforce.ps1 -Mode machine] --> L[lockdown.ps1]
  U[PrivacyEnforce-User<br/>standard user, logon + hourly] --> EU[enforce.ps1 -Mode user]
```

- Scripts live in `C:\PrivacyBackup`. Only admins and SYSTEM can write there.
- `enforce.ps1` checks each value and writes only when it differs. Fixes are logged.
- `lockdown.ps1` covers Chrome policies, location, services, tasks, Defender, hosts, DNS and firewall.
- Not everything is re-applied. Many registry values are set once by setup.

## Custom logic

- **DNS safety check.** Before forcing Mullvad DNS, `lockdown.ps1` confirms the server names resolve to the expected addresses and that port 443 is reachable. If not, DNS is left alone.
- **Plain DNS blocked** except to the Mullvad tunnel resolver (`10.64.0.1`).
- **Driver lookup.** The optional vendor firewall rules find each program in the driver store by file name, so paths work across driver versions.
- **User settings without signing in.** Setup creates the standard user's profile and loads its registry to write policy keys. The rest runs once, automatically, at that user's first sign-in (`scripts/user-setup.ps1`).
- **Update switch.** `update-on.ps1` and `update-off.ps1` toggle the update services, their firewall blocks and the scan task together.
- **Keyboard backlight.** `kbd-backlight.ps1 status|off|low|medium|high` talks to the ASUS ACPI driver without ASUS apps. Installed only with `-Asus`, and **not confirmed working**.

## Safer by default

Without `-MaxLockdown`, setup keeps SmartScreen, clock sync and phishing protection services, does not block activation, and turns the screen off after 10 minutes.

# Security policy

These scripts run as administrator and change security settings. Read them before running.

## Reporting a problem

Please report vulnerabilities privately through [GitHub security advisories](https://github.com/Andrew-most-likely/Window-By-Andrew/security/advisories/new). Do not open a public issue.

## Known trade-offs

These are deliberate, not bugs:

- Windows Update is blocked until you switch it on.
- Defender cloud protection and sample upload are off.
- `-MaxLockdown` also turns off SmartScreen and clock sync.
- The installer downloads the current `main` branch, and also runs the official Scoop and Claude Code install scripts.

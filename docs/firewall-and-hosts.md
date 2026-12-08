# Firewall and hosts

## Outbound block rules

From `scripts/firewall.ps1`. Hardware-specific rules are in `scripts/optional/`. Activation rules (sppsvc, ClipSVC, LicenseManager) apply only with `-MaxLockdown`.

| Rule |
|---|
| PL block CrossDeviceResume.exe |
| PL block discovery UDP 1900,3702,5353,5355 |
| PL block LAN sharing TCP 135,139,445 |
| PL block NetBIOS UDP 137-139 |
| PL block SearchHost.exe |
| PL block service ClipSVC |
| PL block service DoSvc |
| PL block service LicenseManager |
| PL block service sppsvc |
| PL block service TokenBroker |
| PL block service UsoSvc |
| PL block service WaaSMedicSvc |
| PL block service WpnService |
| PL block service WpnUserService |
| PL block service wuauserv |
| PL block ShellExperienceHost.exe |
| PL block StartMenuExperienceHost.exe |
| PL block TextInputHost.exe |
| PL block WSD TCP 5357,5358 |
| PL block CompatTelRunner.exe [System32] |
| PL block DeviceCensus.exe [System32] |
| PL block DiagnosticsHub.StandardCollector.Service.exe [System32] |
| PL block DNS-over-TLS TCP 853 |
| PL block DNS-over-TLS UDP 853 |
| PL block msedge_proxy.exe [Application] |
| PL block msedge.exe [Application] |
| PL block plain DNS TCP v4 (except Mullvad tunnel DNS) |
| PL block plain DNS TCP v6 |
| PL block plain DNS UDP v4 (except Mullvad tunnel DNS) |
| PL block plain DNS UDP v6 |
| PL block service DiagTrack |
| PL block service dmwappushservice |
| PL block service lfsvc |
| PL block wsqmcons.exe [System32] |

## Hosts file blocks (40)

```text
vortex.data.microsoft.com
vortex-win.data.microsoft.com
v10.vortex-win.data.microsoft.com
eu.vortex-win.data.microsoft.com
us.vortex-win.data.microsoft.com
telecommand.telemetry.microsoft.com
telecommand.telemetry.microsoft.com.nsatc.net
oca.telemetry.microsoft.com
oca.microsoft.com
sqm.telemetry.microsoft.com
sqm.microsoft.com
sqm.df.telemetry.microsoft.com
watson.telemetry.microsoft.com
watson.microsoft.com
watson.live.com
df.telemetry.microsoft.com
reports.wes.df.telemetry.microsoft.com
services.wes.df.telemetry.microsoft.com
telemetry.microsoft.com
settings-win.data.microsoft.com
v10.events.data.microsoft.com
v20.events.data.microsoft.com
self.events.data.microsoft.com
browser.events.data.msn.com
redir.metaservices.microsoft.com
choice.microsoft.com
diagnostics.support.microsoft.com
statsfe2.ws.microsoft.com
inference.location.live.net
location-inference-westus.cloudapp.net
mobile.events.data.microsoft.com
dc.services.visualstudio.com
msedge.api.cdp.microsoft.com
config.edge.skype.com
www.msftconnecttest.com
msftconnecttest.com
ipv6.msftconnecttest.com
www.msftncsi.com
dns.msftncsi.com
ipv6.msftncsi.com
```

# Refreshes the file copies embedded in index.html. Run after changing any embedded file.
#   .\tools\build-page.ps1          rebuild
#   .\tools\build-page.ps1 -Check   fail if the page is out of date (used by CI)
param([switch]$Check)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$page = Join-Path $root 'index.html'
$html = [IO.File]::ReadAllText($page)
$tag = '<script id="filedata" type="application/json">'
$a = $html.IndexOf($tag) + $tag.Length
$b = $html.IndexOf('</script>', $a)
$data = $html.Substring($a, $b - $a) | ConvertFrom-Json

# compare as text without CR or BOM, so checkout line endings do not matter
function Normalize([byte[]]$bytes) { [Text.Encoding]::UTF8.GetString($bytes).Replace("`r", '').TrimStart([char]0xFEFF) }

$stale = @()
foreach ($f in $data) {
  $now = [IO.File]::ReadAllBytes((Join-Path $root $f.path))
  if ((Normalize $now) -cne (Normalize ([Convert]::FromBase64String($f.b64)))) {
    $stale += $f.path
    $f.b64 = [Convert]::ToBase64String($now)
  }
}
if (-not $stale) { Write-Host "index.html is up to date ($($data.Count) files)."; return }
if ($Check) { Write-Host "index.html is out of date: $($stale -join ', ')"; exit 1 }
$json = ConvertTo-Json @($data | ForEach-Object { $_ }) -Compress
[IO.File]::WriteAllText($page, $html.Substring(0, $a) + $json + $html.Substring($b), [Text.UTF8Encoding]::new($false))
Write-Host "Updated: $($stale -join ', ')"

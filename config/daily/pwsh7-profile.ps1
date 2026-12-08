oh-my-posh init pwsh | Invoke-Expression
Import-Module Terminal-Icons
Set-PSReadLineOption -PredictionSource History -PredictionViewStyle ListView
Invoke-Expression (& { (zoxide init powershell | Out-String) })
foreach ($c in (Write-Output ls cat cp mv rm mkdir touch head tail wc sort uniq cut tr tee du date)) { Remove-Alias $c -Force -ErrorAction SilentlyContinue; New-Item -Path "Function:\global:$c" -Value ([scriptblock]::Create("coreutils $c @args")) -Force | Out-Null }
function ll { eza -la --icons --git @args }
function cat { bat --paging=never @args }
Set-Alias coreutils "$HOME\scoop\apps\uutils-coreutils\current\coreutils.exe"

<#
  LAB 1 — When Nothing Looks Broken
  Break: subtle DNS misconfiguration on WS1 (public DNS first, DC second)
  Goal: intermittent domain weirdness (timeouts, sometimes works)
#>

$ErrorActionPreference = "Stop"

$PrimaryWrong = "1.1.1.1"
$SecondaryOk  = "10.0.0.10"

$If = Get-NetAdapter | Where-Object Status -eq "Up" | Select-Object -First 1
if (-not $If) { throw "No active NIC found" }

Set-DnsClientServerAddress -InterfaceIndex $If.ifIndex -ServerAddresses @($PrimaryWrong, $SecondaryOk)

# Optional: add suffix search list to amplify 'sometimes works' behavior (safe + reversible)
Set-DnsClientGlobalSetting -SuffixSearchList @("corp.local","local")

ipconfig /flushdns | Out-Null

Write-Host "Lab 1 break applied: WS1 DNS now points to $PrimaryWrong first, then $SecondaryOk." -ForegroundColor Yellow

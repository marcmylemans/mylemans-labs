<#
  LAB 1 — Reset
  Restore correct DNS on WS1 (DC first)
#>

$ErrorActionPreference = "Stop"

$PrimaryOk = "10.0.0.10"

$If = Get-NetAdapter | Where-Object Status -eq "Up" | Select-Object -First 1
if (-not $If) { throw "No active NIC found" }

Set-DnsClientServerAddress -InterfaceIndex $If.ifIndex -ServerAddresses @($PrimaryOk)
Set-DnsClientGlobalSetting -SuffixSearchList @()

ipconfig /flushdns | Out-Null

Write-Host "Lab 1 reset applied: WS1 DNS restored to $PrimaryOk." -ForegroundColor Green

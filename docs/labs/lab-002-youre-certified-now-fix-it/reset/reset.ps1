<#
  LAB 2 — Reset
  Restore WS1 to domain time hierarchy and resync
#>

$ErrorActionPreference = "Stop"

Set-Service w32time -StartupType Automatic
Start-Service w32time -ErrorAction SilentlyContinue

# Return to domain hierarchy time source
w32tm /config /syncfromflags:domhier /update | Out-Null
w32tm /resync /force | Out-Null

Write-Host "Lab 2 reset applied: WS1 set back to domain time sync and resynced." -ForegroundColor Green

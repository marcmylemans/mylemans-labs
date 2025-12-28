<#
  LAB 2 — You’re Certified. Now Fix It.
  Break: skew WS1 time and disable time sync
  Goal: domain auth feels 'basic but impossible' (Kerberos sensitivity)
#>

$ErrorActionPreference = "Stop"

# Stop time service to prevent automatic correction
Stop-Service w32time -Force -ErrorAction SilentlyContinue

# Skew time by +10 minutes (enough to cause real domain pain)
Set-Date -Date (Get-Date).AddMinutes(10)

# Force manual NTP config (kept intentionally wrong for the lab)
w32tm /config /syncfromflags:manual /manualpeerlist:"0.pool.ntp.org" /update | Out-Null

Write-Host "Lab 2 break applied: WS1 time skewed by +10 minutes and time sync disabled." -ForegroundColor Yellow

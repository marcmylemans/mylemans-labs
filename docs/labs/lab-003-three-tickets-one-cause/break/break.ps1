<#
  LAB 3 — Three Tickets. One Cause.
  Break: set DHCP option 006 (DNS Servers) to a dead IP on DC1 (DHCP server)
  Goal: login failures + 'no internet' + slow auth across clients
#>

$ErrorActionPreference = "Stop"

$DeadDns = "10.0.0.254"

# Requires DHCP role installed and at least one IPv4 scope
$scope = Get-DhcpServerv4Scope | Select-Object -First 1
if (-not $scope) { throw "No DHCP scope found on this server." }

Set-DhcpServerv4OptionValue -ScopeId $scope.ScopeId -DnsServer $DeadDns

Write-Host "Lab 3 break applied: DHCP Option 006 set to $DeadDns for scope $($scope.ScopeId)." -ForegroundColor Yellow

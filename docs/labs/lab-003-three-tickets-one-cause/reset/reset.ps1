<#
  LAB 3 — Reset
  Restore DHCP option 006 (DNS Servers) to DC1 IP
#>

$ErrorActionPreference = "Stop"

$GoodDns = "10.0.0.10"

$scope = Get-DhcpServerv4Scope | Select-Object -First 1
if (-not $scope) { throw "No DHCP scope found on this server." }

Set-DhcpServerv4OptionValue -ScopeId $scope.ScopeId -DnsServer $GoodDns

Write-Host "Lab 3 reset applied: DHCP Option 006 restored to $GoodDns for scope $($scope.ScopeId)." -ForegroundColor Green

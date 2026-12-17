<#
.SYNOPSIS
    Identifies idle/unattached Azure resources for FinOps cost optimization.
#>
param(
    [switch]$WhatIfCleanup
)

$ErrorActionPreference = "Stop"

$orphanDisks = Get-AzDisk | Where-Object { $null -eq $_.ManagedBy }
$orphanNics  = Get-AzNetworkInterface | Where-Object { $null -eq $_.VirtualMachine }
$unusedPips  = Get-AzPublicIpAddress | Where-Object { $null -eq $_.IpConfiguration }

Write-Host "=== FinOps Cost Optimization Audit ===" -ForegroundColor Cyan
Write-Host "Unattached Disks : $($orphanDisks.Count)"
Write-Host "Orphaned NICs    : $($orphanNics.Count)"
Write-Host "Unused Public IPs: $($unusedPips.Count)"

$report = @()
$orphanDisks | ForEach-Object { $report += [pscustomobject]@{ Type = "Disk"; Name = $_.Name; RG = $_.ResourceGroupName; SizeGB = $_.DiskSizeGB } }
$orphanNics  | ForEach-Object { $report += [pscustomobject]@{ Type = "NIC";  Name = $_.Name; RG = $_.ResourceGroupName; SizeGB = 0 } }
$unusedPips  | ForEach-Object { $report += [pscustomobject]@{ Type = "PIP";  Name = $_.Name; RG = $_.ResourceGroupName; SizeGB = 0 } }

$report | Format-Table -AutoSize

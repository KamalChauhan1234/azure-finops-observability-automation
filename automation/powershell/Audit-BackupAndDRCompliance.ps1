<#
.SYNOPSIS
    Audits Azure VMs against Recovery Services Vault backup protection status.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroupName
)

$ErrorActionPreference = "Stop"
$vms = Get-AzVM -ResourceGroupName $ResourceGroupName

foreach ($vm in $vms) {
    $backupStatus = Get-AzRecoveryServicesBackupStatus -Name $vm.Name -ResourceGroupName $vm.ResourceGroupName -Type AzureVM
    [pscustomobject]@{
        VMName         = $vm.Name
        Location       = $vm.Location
        BackedUp       = $backupStatus.BackedUp
        VaultId        = $backupStatus.VaultId
    }
}

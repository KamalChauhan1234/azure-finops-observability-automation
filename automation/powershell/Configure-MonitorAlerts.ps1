<#
.SYNOPSIS
    Configures Azure Monitor Action Group and VM CPU Metric Alert.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroupName,

    [Parameter(Mandatory = $true)]
    [string]$ActionGroupName,

    [Parameter(Mandatory = $true)]
    [string]$AlertEmail
)

$receiver = New-AzActionGroupReceiver -Name "DevOpsOnCall" -EmailReceiver -EmailAddress $AlertEmail
Set-AzActionGroup -ResourceGroupName $ResourceGroupName -Name $ActionGroupName -ShortName "DevOpsAG" -Receiver $receiver
Write-Host "Action Group '$ActionGroupName' configured for $AlertEmail." -ForegroundColor Green

<#
.SYNOPSIS
    Generates an Azure workload & FinOps summary and emails it via Microsoft Graph API.
.DESCRIPTION
    Designed for Azure Automation Runbooks using Managed Identity / Workload Identity.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$SenderUserPrincipalName,

    [Parameter(Mandatory = $true)]
    [string]$RecipientEmail
)

$ErrorActionPreference = "Stop"

# Collect unattached disks and stopped VMs as FinOps indicators
$unattachedDisks = Get-AzDisk | Where-Object { $null -eq $_.ManagedBy }
$unusedPips      = Get-AzPublicIpAddress | Where-Object { $null -eq $_.IpConfiguration }

$htmlBody = @"
<h2>Azure Operational & FinOps Daily Report</h2>
<p><b>Generated:</b> $(Get-Date -Format "yyyy-MM-dd HH:mm UTC")</p>
<ul>
  <li><b>Unattached Managed Disks:</b> $($unattachedDisks.Count)</li>
  <li><b>Unassociated Public IPs:</b> $($unusedPips.Count)</li>
</ul>
"@

# Obtain Microsoft Graph access token via Az.Accounts context
$token = (Get-AzAccessToken -ResourceUrl "https://graph.microsoft.com").Token
$headers = @{
    Authorization  = "Bearer $token"
    "Content-Type" = "application/json"
}

$payload = @{
    message = @{
        subject = "Azure Health & FinOps Automation Report"
        body    = @{ contentType = "HTML"; content = $htmlBody }
        toRecipients = @(@{ emailAddress = @{ address = $RecipientEmail } })
    }
    saveToSentItems = $false
} | ConvertTo-Json -Depth 6

Invoke-RestMethod -Method Post `
    -Uri "https://graph.microsoft.com/v1.0/users/$SenderUserPrincipalName/sendMail" `
    -Headers $headers `
    -Body $payload

Write-Host "Graph API operational report sent to $RecipientEmail." -ForegroundColor Green

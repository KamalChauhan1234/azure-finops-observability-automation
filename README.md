<div align="center">

# Azure FinOps, Observability & Governance Automation

[![PowerShell](https://img.shields.io/badge/PowerShell-Azure_Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](automation/powershell/)
[![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-Log_Analytics_KQL-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](observability/kql-queries/)
[![Grafana & Prometheus](https://img.shields.io/badge/Grafana_%26_Prometheus-AKS_Telemetry-F46800?style=for-the-badge&logo=grafana&logoColor=white)](observability/monitoring-stacks/)
[![Azure Policy](https://img.shields.io/badge/Azure_Policy-FinOps_%26_Security-10B981?style=for-the-badge)](policies/azure-policy/)

**Production-ready PowerShell runbooks, Microsoft Graph API reporting automation, Log Analytics KQL alerts (probe failures & performance gaps), Prometheus/Grafana AKS configs, Backup & DR audits, and Azure Policy guardrails.**

</div>

---

## Observability & Automated Governance Flow

```mermaid
flowchart LR
    Workloads["Azure Workloads<br/>(AKS, App Services, VMs, App Gateway WAF)"] --> Law["Azure Monitor & Log Analytics"]
    Workloads --> Prom["Prometheus & Grafana"]
    Law --> KQL["Custom KQL Alerts & Action Groups<br/>(Probe Failures & Performance Gaps)"]
    Law --> Auto["Azure Automation + PowerShell"]
    Auto --> Graph["Microsoft Graph API<br/>(Automated Health & FinOps Email Reports)"]
    Pol["Azure Policy Guardrails<br/>(Tags, Regions, Zero Public IPs)"] --> Workloads
```

---

## Repository Structure

```text
azure-finops-observability-automation/
├── automation/powershell/
│   ├── Invoke-AzureHealthReportGraphAPI.ps1 # Azure Automation + Graph API report mailer
│   ├── Optimize-UnusedAzureResources.ps1    # Detects unattached disks, idle PIPs & orphan NICs
│   ├── Audit-BackupAndDRCompliance.ps1      # Audits VM Recovery Services Vault backup compliance
│   └── Configure-MonitorAlerts.ps1          # Deploys Action Groups & Metric/Log alerts
├── policies/azure-policy/
│   ├── enforce-mandatory-tags.json          # Require Environment, Owner & CostCenter tags
│   ├── deny-public-ip-workload-subnets.json # Enforce Bastion-only admin access (no workload PIPs)
│   ├── require-https-appgateway-waf.json    # Enforce HTTPS-only / TLS 1.2+ on App Services
│   └── allowed-locations-india-usa.json     # Restrict deployments to India & USA regions
├── observability/
│   ├── kql-queries/
│   │   ├── probe-failure-diagnostics.kql    # App Gateway backend health probe failure alert
│   │   ├── appgateway-waf-5xx-alerts.kql    # WAF blocks & HTTP 5xx spike detection
│   │   ├── aks-pod-resource-saturation.kql  # AKS container CPU/memory threshold check
│   │   └── vm-heartbeat-availability.kql    # VM availability & heartbeat gap detection
│   └── monitoring-stacks/
│       ├── prometheus-aks-scrape.yaml       # Prometheus scrape targets for AKS workloads
│       └── grafana-azure-aks-dashboard.json # Starter Grafana dashboard JSON
├── .gitignore
└── LICENSE
```

---

## Quick Start

```powershell
# 1. Audit unattached disks, orphan NICs, and unused Public IPs for FinOps savings
./automation/powershell/Optimize-UnusedAzureResources.ps1

# 2. Verify Backup & DR compliance across production VMs
./automation/powershell/Audit-BackupAndDRCompliance.ps1 -ResourceGroupName "rg-kamalapp-prod-ind"

# 3. Assign mandatory FinOps tags policy
az policy definition create --name "enforce-mandatory-tags" --rules "./policies/azure-policy/enforce-mandatory-tags.json"
```

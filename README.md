# Observability Platform – Government and Public Sector Engagement

## Overview
This project delivers a comprehensive **observability and cost governance platform** for a city government agency running Azure workloads. The platform addresses critical gaps in monitoring, alerting, backup, and cloud cost accountability.

## Problem Statement
The agency faced major operational and financial risks:
- **No alerting** for VM failures or high resource utilization
- **No backup policies** on critical resources
- **No cost dashboards** or budget controls
- **Result:** A VM outage went undetected for 6 hours and cloud spend jumped 40%, putting future budgets at risk

## What I Built
- **Log Analytics Workspace** for centralized observability
- **VM Heartbeat Alert:** Notifies within 10 minutes of VM downtime
- **High CPU Alert:** Triggers when CPU exceeds 85% for 5 minutes
- **Action Group:** Routes alerts to on-call engineers via email
- **Recovery Services Vault:** Daily backup policy at 2am
- **KQL Query Library:** Tracks VM health, failed logins, cost trends, and backup verification

## KQL Query Library
- `kql/vm-health.kql`: VM heartbeat, CPU, memory, and availability
- `kql/failed-logins.kql`: Security events and unauthorized access attempts
- `kql/cost-trends.kql`: Spend trends and resource tagging compliance
- `kql/backup-status.kql`: Backup success rates and nightly verification

## Technologies Used
- **Azure Monitor**
- **Log Analytics**
- **KQL**
- **Azure Monitor Alerts**
- **Action Groups**
- **Recovery Services Vault**
- **Azure Backup**
- **Terraform**
- **Azure CLI**
2. Deploy infrastructure using provided Terraform or Azure CLI scripts.
3. Configure Log Analytics Workspace and connect Azure resources.
4. Import KQL queries from the `kql/` directory into Log Analytics for dashboards and reports.
5. Set up alert rules and Action Groups for proactive monitoring and notifications.
6. Enable backup policies and verify with nightly KQL backup checks.

## Engagement Outcome
- **VM failures now detected within 10 minutes** (previously 6 hours)
- **Daily automated backup verification** replaces manual checks
- **Cost visibility dashboards** ready for council budget review, supporting future cloud investments
- **Complete observability and accountability framework** delivered

## Author
**Magela Bobby Akinola**  
[LinkedIn](https://linkedin.com/in/magela-akinola) | [Portfolio](https://magela84.github.io/magela-portfolio-website/) | [GitHub](https://github.com/Magela84)

## Usage
1. Clone the repo:

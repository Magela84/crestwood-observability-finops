# Observability Platform — Government and Public Sector Engagement

## Engagement Overview
A city government agency running Azure workloads for 18 months
with zero monitoring in place. A VM went down for 6 hours before
anyone noticed. The Azure bill jumped 40 percent with no
explanation. City council refused to approve the next year cloud
budget until an accountability framework was in place.

## Problem Statement
No alerting existed for VM failures or high resource utilization.
No backup policies were configured on any resource. No budget
controls or cost visibility dashboards were in place.

## What I Built
- Log Analytics Workspace as central observability store
- VM heartbeat alert — fires within 10 minutes of VM going down
- High CPU alert — fires when CPU exceeds 85 percent for 5 minutes
- Action Group routing alerts to on-call engineer via email
- Recovery Services Vault with daily backup policy at 2am
- KQL query library covering VM health failed logins cost trends
  and backup verification

## KQL Query Library
- kql/vm-health.kql       VM heartbeat CPU memory availability
- kql/failed-logins.kql   Security events unauthorized access
- kql/cost-trends.kql     Spend trends resource tagging compliance
- kql/backup-status.kql   Backup success rates nightly verification

## Technologies Used
Azure Monitor, Log Analytics, KQL, Azure Monitor Alerts,
Action Groups, Recovery Services Vault, Azure Backup,
Terraform, Azure CLI

## Engagement Outcome
Delivered a complete observability and cost governance platform.
VM failures now detected within 10 minutes instead of 6 hours.
Daily automated backup verification replaces manual checks.
Cost visibility dashboard ready for council budget review.

## Author
Cloud Engineer - Magela84

locals {
  name_prefix = "${var.project}-${var.environment}"
  common_tags = {
    environment = var.environment
    project     = var.project
    managed_by  = "terraform"
    owner       = var.owner
    sector      = "government"
  }
}

resource "azurerm_resource_group" "main" {
  name     = "rg-${local.name_prefix}"
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_log_analytics_workspace" "main" {
  name                = "law-${local.name_prefix}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  tags                = local.common_tags
}

resource "azurerm_monitor_action_group" "main" {
  name                = "ag-${local.name_prefix}-oncall"
  resource_group_name = azurerm_resource_group.main.name
  short_name          = "oncall"
  tags                = local.common_tags
  email_receiver {
    name          = "on-call-engineer"
    email_address = var.alert_email
  }
}

resource "azurerm_monitor_metric_alert" "high_cpu" {
  name                     = "alert-high-cpu-${local.name_prefix}"
  resource_group_name      = azurerm_resource_group.main.name
  scopes                   = [azurerm_resource_group.main.id]
  description              = "Alert when VM CPU exceeds 85 percent"
  severity                 = 2
  frequency                = "PT5M"
  window_size              = "PT5M"
  target_resource_type     = "Microsoft.Compute/virtualMachines"
  target_resource_location = var.location
  tags                     = local.common_tags
  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }
  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

resource "azurerm_recovery_services_vault" "main" {
  name                = "rsv-${local.name_prefix}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "Standard"
  soft_delete_enabled = true
  tags                = local.common_tags
}

resource "azurerm_backup_policy_vm" "main" {
  name                = "backup-policy-${local.name_prefix}"
  resource_group_name = azurerm_resource_group.main.name
  recovery_vault_name = azurerm_recovery_services_vault.main.name
  backup {
    frequency = "Daily"
    time      = "02:00"
  }
  retention_daily {
    count = var.backup_retention_days
  }
}

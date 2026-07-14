output "resource_group_name" {
  description = "The name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.main.id
}

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.main.name
}

output "log_analytics_customer_id" {
  description = "The customer ID used in KQL queries and diagnostic settings"
  value       = azurerm_log_analytics_workspace.main.workspace_id
}

output "action_group_id" {
  description = "The ID of the Action Group for alert notifications"
  value       = azurerm_monitor_action_group.main.id
}

output "recovery_vault_name" {
  description = "The name of the Recovery Services Vault"
  value       = azurerm_recovery_services_vault.main.name
}

output "backup_policy_id" {
  description = "The ID of the VM backup policy"
  value       = azurerm_backup_policy_vm.main.id
}

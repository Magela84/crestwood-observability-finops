variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "project" {
  description = "Project name for naming and tagging"
  type        = string
  default     = "crestwood"
}

variable "owner" {
  description = "Owner of these resources"
  type        = string
  default     = "Magela84"
}

variable "log_retention_days" {
  description = "Log Analytics retention in days"
  type        = number
  default     = 30
  # Increase to 90 for government compliance requirements
}

variable "alert_email" {
  description = "Email address for alert notifications"
  type        = string
  default     = "alerts@example.com"
}

variable "monthly_budget_amount" {
  description = "Monthly Azure budget in USD"
  type        = number
  default     = 500
}

variable "backup_retention_days" {
  description = "Number of days to retain VM backups"
  type        = number
  default     = 30
}

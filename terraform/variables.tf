
variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "eastus"
}

variable "project_name" {
  description = "Project name for Azure resources"
  type        = string
  default     = "infraauto"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

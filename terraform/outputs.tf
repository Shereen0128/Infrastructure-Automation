
# Resource Group Name
output "resource_group_name" {
  description = "Name of the Azure Resource Group"
  value       = azurerm_resource_group.main.name
}

# Azure Container Registry Name
output "container_registry_name" {
  description = "Name of the Azure Container Registry"
  value       = azurerm_container_registry.main.name
}

# Azure Container Registry Login Server
output "container_registry_login_server" {
  description = "Login server of Azure Container Registry"
  value       = azurerm_container_registry.main.login_server
}

# Container Apps Environment Name
output "container_app_environment_name" {
  description = "Name of the Container Apps Environment"
  value       = azurerm_container_app_environment.main.name
}

# Container App Name
output "container_app_name" {
  description = "Name of the Azure Container App"
  value       = azurerm_container_app.main.name
}

# Application URL
output "application_url" {
  description = "Public URL of the deployed application"
  value       = "https://${azurerm_container_app.main.latest_revision_fqdn}"
}

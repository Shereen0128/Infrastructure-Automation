
output "resource_group_name" {
  description = "Azure Resource Group name"
  value       = azurerm_resource_group.main.name
}

output "container_registry_name" {
  description = "Azure Container Registry name"
  value       = azurerm_container_registry.main.name
}

output "container_registry_login_server" {
  description = "ACR login server"
  value       = azurerm_container_registry.main.login_server
}

output "container_app_environment_name" {
  description = "Container Apps Environment name"
  value       = azurerm_container_app_environment.main.name
}

output "container_app_name" {
  description = "Container App name"
  value       = azurerm_container_app.main.name
}

output "application_url" {
  description = "Deployed application URL"
  value       = "https://${azurerm_container_app.main.ingress[0].fqdn}"
}

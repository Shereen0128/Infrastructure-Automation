
# Azure Resource Group
resource "azurerm_resource_group" "main" {
  name     = "${var.project_name}-${var.environment}-rg"
  location = var.location

  tags = {
    project     = "Infrastructure-Automation"
    environment = var.environment
    managed_by  = "Terraform"
  }
}

# Azure Container Registry
resource "azurerm_container_registry" "main" {
  name                = "infraautosh2026acr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = {
    project     = "Infrastructure-Automation"
    environment = var.environment
    managed_by  = "Terraform"
  }
}

# Azure Container Apps Environment
resource "azurerm_container_app_environment" "main" {
  name                = "${var.project_name}-${var.environment}-env"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = {
    project     = "Infrastructure-Automation"
    environment = var.environment
    managed_by  = "Terraform"
  }
}

# Azure Container App
resource "azurerm_container_app" "main" {
  name                         = "${var.project_name}-${var.environment}-app"
  container_app_environment_id = azurerm_container_app_environment.main.id
  resource_group_name          = azurerm_resource_group.main.name
  revision_mode                = "Single"

  template {
    min_replicas = 1
    max_replicas = 2

    container {
      name   = "infraauto-web"
      image  = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
      cpu    = 0.5
      memory = "1Gi"
    }
  }

  ingress {
    external_enabled = true
    target_port      = 80
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  tags = {
    project     = "Infrastructure-Automation"
    environment = var.environment
    managed_by  = "Terraform"
  }
}

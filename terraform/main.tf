
data "azurerm_client_config" "current" {}

# Resource Group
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
}

# Container Apps Environment
resource "azurerm_container_app_environment" "main" {
  name                = "${var.project_name}-${var.environment}-env"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

# Azure Key Vault
resource "azurerm_key_vault" "main" {
  name                = "infraautosh2026kv"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false

  tags = {
    project     = "Infrastructure-Automation"
    environment = var.environment
    managed_by  = "Terraform"
  }
}

# User Assigned Managed Identity
resource "azurerm_user_assigned_identity" "main" {
  name                = "${var.project_name}-${var.environment}-identity"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

# Allow Container App to read Key Vault secrets
resource "azurerm_role_assignment" "key_vault_access" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.main.principal_id
}

# Allow Terraform user to create Key Vault secrets
resource "azurerm_role_assignment" "terraform_secret_access" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}

# Store application secret
resource "azurerm_key_vault_secret" "app_secret" {
  name         = "app-secret"
  value        = var.app_secret
  key_vault_id = azurerm_key_vault.main.id

  depends_on = [
    azurerm_role_assignment.terraform_secret_access
  ]
}

# Allow Container App to pull images from ACR
resource "azurerm_role_assignment" "acr_pull" {
  scope                = azurerm_container_registry.main.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.main.principal_id
}

# Azure Container App
resource "azurerm_container_app" "main" {
  name                         = "${var.project_name}-${var.environment}-app"
  container_app_environment_id = azurerm_container_app_environment.main.id
  resource_group_name          = azurerm_resource_group.main.name
  revision_mode                = "Single"

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.main.id]
  }

  registry {
    server   = azurerm_container_registry.main.login_server
    identity = azurerm_user_assigned_identity.main.id
  }

  secret {
    name                = "app-secret"
    identity            = azurerm_user_assigned_identity.main.id
    key_vault_secret_id = azurerm_key_vault_secret.app_secret.versionless_id
  }

  template {
    min_replicas = 0
    max_replicas = 2

    container {
      name   = "infraauto-web"
      image  = var.container_image
      cpu    = 0.5
      memory = "1Gi"

      env {
        name        = "APP_SECRET"
        secret_name = "app-secret"
      }
    }
  }

  ingress {
    external_enabled = true
    target_port      = var.container_port
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  depends_on = [
    azurerm_role_assignment.key_vault_access,
    azurerm_role_assignment.acr_pull
  ]
}

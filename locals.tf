locals {
  acr_uri               = local.private_acr ? local.private_acr_uri : "csazureipam.azurecr.io"
  deploy_as_container   = true
  deploy_as_func        = false
  existing_la_workspace = "[null]" # Set as null to provision a new workspace
  health_check_path     = "/api/status"
  location              = "useast"
  private_acr           = false
  private_acr_uri       = local.private_acr ? module.container_registry.acr_uri : ""

  app_settings = {
    "AZURE_ENV"                           = "AZURE_PUBLIC"
    "COSMOS_URL"                          = module.cosmos_db.cosmos_document_endpoint
    "DATABASE_NAME"                       = module.cosmos_db.cosmos_database_name
    "CONTAINER_NAME"                      = module.cosmos_db.cosmos_container_name
    "MANAGED_IDENTITY_ID"                 = "@Microsoft.KeyVault(SecretUri=${module.key_vault.key_vault_uri}secrets/IDENTITY-ID/)"
    "UI_APP_ID"                           = "@Microsoft.KeyVault(SecretUri=${module.key_vault.key_vault_uri}secrets/UI-ID/)"
    "ENGINE_APP_ID"                       = "@Microsoft.KeyVault(SecretUri=${module.key_vault.key_vault_uri}secrets/ENGINE-ID/)"
    "ENGINE_APP_SECRET"                   = "@Microsoft.KeyVault(SecretUri=${module.key_vault.key_vault_uri}secrets/ENGINE-SECRET/)"
    "TENANT_ID"                           = "@Microsoft.KeyVault(SecretUri=${module.key_vault.key_vault_uri}secrets/TENANT-ID/)"
    "KEYVAULT_URL"                        = module.key_vault.key_vault_uri
    "WEBSITE_HEALTHCHECK_MAXPINGFAILURES" = "3"
    "WEBSITE_ENABLE_SYNC_UPDATE_SITE"     = local.deploy_as_container ? "true" : null
    "DOCKER_REGISTRY_SERVER_URL"          = local.deploy_as_container ? local.private_acr ? "https://${local.private_acr_uri}" : "https://index.docker.io/v1" : null
    "SCM_DO_BUILD_DURING_DEPLOYMENT"      = !local.deploy_as_container ? "true" : null
  }

  key_vault_secrets = {
    IDENTITY-ID = {
      value           = module.managed_identity.client_id
      content_type    = "text/plain"
      expiration_date = "2025-01-31T00:00:00Z"
    }
    UI-ID = {
      value           = var.uiappid
      content_type    = "text/plain"
      expiration_date = "2025-01-31T00:00:00Z"
    }
    ENGINE-ID = {
      value           = var.engineappid
      content_type    = "text/plain"
      expiration_date = "2025-01-31T00:00:00Z"
    }
    ENGINE-SECRET = {
      value           = var.engineappsecret
      content_type    = "text/plain"
      expiration_date = "2025-01-31T00:00:00Z"
    }
    TENANT-ID = {
      value           = data.azurerm_client_config.current.tenant_id
      content_type    = "text/plain"
      expiration_date = "2025-01-31T00:00:00Z"
    }
    COSMOS-KEY = {
      value           = module.cosmos_db.cosmos_primary_key
      content_type    = "password"
      expiration_date = "2025-01-31T12:00:00Z"
    }
  }

resource_names = {
    type = map(string)
    default = {
      resource_group     = "[INFRA-USEAST-CS-RG]"
      app_service        = "[INFRA-USEAST-CS-APP]"
      app_service_plan   = "[INFRA-USEAST-CS-ASP]"
      container_registry = "[INFRA-USEAST-CS-CR]"
      cosmos_account     = "[INFRA-USEAST-CS-COSMOS]"
      cosmos_database    = "[INFRA-USEAST-CS-CDB]"
      cosmos_container   = "[INFRA-USEAST-CS-CC]"
      function           = "[INFRA-USEAST-CS-FA]"
      function_plan      = "[INFRA-USEAST-CS-FPLAN]"
      key_vault          = "[INFRA-USEAST-CS-KV]"
      managed_identity   = "[INFRA-USEAST-CS-MI]"
      storage_account    = "[INFRA-USEAST-CS-SA]"
      workspace          = "[INFRA-USEAST-CS-LA]"
    }
  }


  tags = {
    "[TAG 1]" = "[Adam Pratt]"
    "[TAG 2]" = "[3Cloud Solutions, LLC.]"
    "[TAG 3]" = "[Cloud Platform]"
  }
}

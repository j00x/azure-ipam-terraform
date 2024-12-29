terraform {
  backend "azurerm" {
    storage_account_name = "[INFRA-USEAST-CS-SA]"
    container_name       = "[INFRA-USEAST-CS-CR]"
    resource_group_name  = "[INFRA-USEAST-CS-RG]"
    key                  = "[ipam].tfstate"
    subscription_id      = "[c5d35f87-827d-4224-85d9-a5fac1b90b9b]"
  }
}

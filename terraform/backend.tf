terraform {
  backend "azurerm" {
    resource_group_name  = "rg-gitops-platform"
    storage_account_name = "stgitopsyanistate"
    container_name       = "tfstate"
    key                  = "gitops-platform.tfstate"
  }
}

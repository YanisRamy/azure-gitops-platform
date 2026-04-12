output "aks_cluster_name" {
  description = "Nom du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "acr_login_server" {
  description = "URL du registre Docker"
  value       = azurerm_container_registry.acr.login_server
}

output "resource_group_name" {
  description = "Nom du resource group"
  value       = data.azurerm_resource_group.main.name
}

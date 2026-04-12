variable "location" {
  description = "La région Azure où tout sera déployé"
  type        = string
  default     = "francecentral"
}

variable "resource_group_name" {
  description = "Le nom du resource group"
  type        = string
  default     = "rg-gitops-platform"
}

variable "project_name" {
  description = "Nom court du projet, utilisé pour nommer les ressources"
  type        = string
  default     = "gitops"
}

variable "aks_node_count" {
  description = "Nombre de noeuds dans le cluster Kubernetes"
  type        = number
  default     = 2
}

variable "aks_node_size" {
  description = "Taille des machines virtuelles pour AKS"
  type        = string
  default     = "Standard_B2s_v2"
}

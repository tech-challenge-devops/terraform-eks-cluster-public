variable "cluster_name" {
  description = "Nome do cluster EKS"
  type        = string
}

variable "kubernetes_version" {
  description = "Versão do Kubernetes para o cluster EKS"
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs das subnets privadas, usadas pelo Managed Node Group"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "IDs das subnets públicas, usadas pelo control plane do EKS"
  type        = list(string)
}

variable "cluster_endpoint_public_access" {
  description = "Habilita o acesso público ao endpoint da API do cluster"
  type        = bool
  default     = true
}

variable "cluster_endpoint_private_access" {
  description = "Habilita o acesso privado ao endpoint da API do cluster"
  type        = bool
  default     = true
}

variable "authentication_mode" {
  description = "Modo de autenticação do cluster: CONFIG_MAP, API ou API_AND_CONFIG_MAP (necessário para EKS Access Entries)"
  type        = string
  default     = "API_AND_CONFIG_MAP"

  validation {
    condition     = contains(["CONFIG_MAP", "API", "API_AND_CONFIG_MAP"], var.authentication_mode)
    error_message = "authentication_mode deve ser CONFIG_MAP, API ou API_AND_CONFIG_MAP."
  }
}

variable "node_instance_types" {
  description = "Tipos de instância EC2 usados pelo Managed Node Group. O padrão é Graviton (arm64), mais barato e eficiente que x86; precisa combinar com node_ami_type."
  type        = list(string)
  default     = ["t4g.medium"]
}

variable "node_ami_type" {
  description = "Tipo da AMI dos nós. AL2023_ARM_64_STANDARD para Graviton (arm64); use AL2023_x86_64_STANDARD se trocar para tipos x86 (t3, m5...)."
  type        = string
  default     = "AL2023_ARM_64_STANDARD"
}

variable "node_capacity_type" {
  description = "Tipo de capacidade das instâncias (ON_DEMAND ou SPOT)"
  type        = string
  default     = "ON_DEMAND"
}

variable "node_desired_size" {
  description = "Quantidade desejada de nós no node group"
  type        = number
}

variable "node_min_size" {
  description = "Quantidade mínima de nós no node group"
  type        = number
}

variable "node_max_size" {
  description = "Quantidade máxima de nós no node group"
  type        = number
}

variable "tags" {
  description = "Tags adicionais aplicadas aos recursos do módulo"
  type        = map(string)
  default     = {}
}

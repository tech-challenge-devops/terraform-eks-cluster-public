output "cluster_name" {
  description = "Nome do cluster EKS"
  value       = aws_eks_cluster.main.name
}

output "cluster_arn" {
  description = "ARN do cluster EKS"
  value       = aws_eks_cluster.main.arn
}

output "cluster_endpoint" {
  description = "Endpoint da API do cluster EKS"
  value       = aws_eks_cluster.main.endpoint
}

output "cluster_certificate_authority_data" {
  description = "Certificado CA do cluster (base64), usado na configuração do kubeconfig"
  value       = aws_eks_cluster.main.certificate_authority[0].data
}

output "cluster_security_group_id" {
  description = "ID do Security Group gerenciado pelo EKS para o cluster"
  value       = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
}

output "oidc_provider_arn" {
  description = "ARN do provedor OIDC do cluster, usado para configurar IRSA"
  value       = aws_iam_openid_connect_provider.eks.arn
}

output "oidc_provider_url" {
  description = "URL do provedor OIDC do cluster (sem o prefixo https://)"
  value       = replace(aws_eks_cluster.main.identity[0].oidc[0].issuer, "https://", "")
}

output "cluster_iam_role_arn" {
  description = "ARN da IAM Role do control plane"
  value       = aws_iam_role.cluster.arn
}

output "node_iam_role_arn" {
  description = "ARN da IAM Role dos worker nodes"
  value       = aws_iam_role.node.arn
}

output "node_group_id" {
  description = "ID do Managed Node Group"
  value       = aws_eks_node_group.main.id
}

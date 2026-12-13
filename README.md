# terraform-eks-cluster

Módulo Terraform reutilizável para provisionar um cluster Amazon EKS completo:
IAM roles, control plane, provedor OIDC (IRSA) e um Managed Node Group.

## Recursos criados

- IAM Role do control plane com `AmazonEKSClusterPolicy`.
- IAM Role dos worker nodes com `AmazonEKSWorkerNodePolicy`,
  `AmazonEKS_CNI_Policy` e `AmazonEC2ContainerRegistryReadOnly`.
- `aws_eks_cluster` (control plane / API Server).
- `aws_iam_openid_connect_provider`, habilitando **IRSA** (IAM Roles for
  Service Accounts).
- `aws_eks_node_group` (Managed Node Group) associado **exclusivamente** às
  subnets privadas informadas.

## Uso

```hcl
module "eks" {
  source = "git::https://github.com/<SEU_USUARIO_OU_ORG>/terraform-eks-cluster.git?ref=v1.0.0"

  cluster_name       = "cloud-native-eks"
  kubernetes_version = "1.30"
  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids

  node_instance_types = ["t4g.medium"]
  node_desired_size   = 2
  node_min_size       = 2
  node_max_size       = 4
  node_capacity_type  = "ON_DEMAND"

  tags = {
    Project = "cloud-native"
  }
}
```

Pré-requisito: uma VPC com subnets públicas e privadas (ex.: o módulo
`terraform-eks-vpc`).

## Variáveis

| Nome | Descrição | Padrão |
|---|---|---|
| `cluster_name` | Nome do cluster EKS | — |
| `kubernetes_version` | Versão do Kubernetes | — |
| `private_subnet_ids` | Subnets privadas (worker nodes) | — |
| `public_subnet_ids` | Subnets públicas (control plane) | — |
| `cluster_endpoint_public_access` | Endpoint público da API | `true` |
| `cluster_endpoint_private_access` | Endpoint privado da API | `true` |
| `authentication_mode` | Modo de autenticação (`API_AND_CONFIG_MAP` habilita EKS Access Entries) | `"API_AND_CONFIG_MAP"` |
| `node_instance_types` | Tipos de instância EC2 (Graviton/arm64 por padrão) | `["t4g.medium"]` |
| `node_ami_type` | AMI dos nós (`AL2023_ARM_64_STANDARD` para Graviton; `AL2023_x86_64_STANDARD` para x86) | `AL2023_ARM_64_STANDARD` |
| `node_capacity_type` | `ON_DEMAND` ou `SPOT` | `ON_DEMAND` |
| `node_desired_size` / `node_min_size` / `node_max_size` | Scaling config | — |
| `tags` | Tags adicionais | `{}` |

## Outputs

- `cluster_name`, `cluster_arn`, `cluster_endpoint`
- `cluster_certificate_authority_data`
- `cluster_security_group_id`
- `oidc_provider_arn`, `oidc_provider_url`
- `cluster_iam_role_arn`, `node_iam_role_arn`
- `node_group_id`

## Exemplos por ambiente

`examples/dev`, `examples/hml` e `examples/prd` instanciam este módulo com
valores típicos de cada estágio (tipo de instância, scaling config). Usam
`subnet_ids` fictícios — servem de referência de uso e de alvo de
validação estática no CI, não são aplicados isoladamente.

## CI (GitHub Actions)

`.github/workflows/terraform-ci.yml` roda em PRs e pushes para `main`:

- `terraform fmt -check -recursive`
- `terraform init -backend=false` + `terraform validate` no módulo raiz e em
  cada `examples/<env>`
- `tflint`
- `checkov` (scan de segurança, `soft_fail: true` por enquanto)

## Versionamento

Este repositório segue tags semânticas (`v1.0.0`, `v1.1.0`, ...). Consumidores
devem sempre fixar um `ref` na URL do `source` para evitar quebras inesperadas.

## Tags e custos

Todo recurso que aceita tag recebe, além das tags de `var.tags`:

| Tag | Valor neste módulo |
| --- | --- |
| `Module` | `terraform-eks-cluster` (de qual repositório o recurso vem) |
| `Component` | `eks` (agrupa o custo por tipo de componente) |
| `Name` | `<cluster_name>` (cluster), `<cluster_name>-ng` (node group), `-cluster-role`, `-node-role`, `-oidc` |

`Project`, `Environment`, `Application` e `CostCenter` vêm de `var.tags`:
o `terraform-eks-infra` passa as mesmas tags a todos os módulos. No Cost
Explorer, ative essas tags em *Billing → Cost allocation tags* e filtre ou
agrupe por elas (as tags demoram até 24 horas para aparecer).

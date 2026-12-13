provider "aws" {
  region = "us-east-1"
}

module "eks" {
  source = "../../"

  cluster_name       = "cloud-native-eks-hml"
  kubernetes_version = "1.30"
  private_subnet_ids = ["subnet-00000000000000005", "subnet-00000000000000006"]
  public_subnet_ids  = ["subnet-00000000000000007", "subnet-00000000000000008"]

  node_instance_types = ["t4g.medium"]
  node_capacity_type  = "ON_DEMAND"
  node_desired_size   = 2
  node_min_size       = 2
  node_max_size       = 4

  tags = {
    Environment = "hml"
  }
}

provider "aws" {
  region = "us-east-1"
}

module "eks" {
  source = "../../"

  cluster_name       = "cloud-native-eks-dev"
  kubernetes_version = "1.30"
  private_subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
  public_subnet_ids  = ["subnet-00000000000000003", "subnet-00000000000000004"]

  node_instance_types = ["t4g.medium"]
  node_capacity_type  = "ON_DEMAND"
  node_desired_size   = 2
  node_min_size       = 2
  node_max_size       = 3

  tags = {
    Environment = "dev"
  }
}

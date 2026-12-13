provider "aws" {
  region = "us-east-1"
}

module "eks" {
  source = "../../"

  cluster_name       = "cloud-native-eks-prd"
  kubernetes_version = "1.30"
  private_subnet_ids = ["subnet-00000000000000009", "subnet-00000000000000010", "subnet-00000000000000011"]
  public_subnet_ids  = ["subnet-00000000000000012", "subnet-00000000000000013", "subnet-00000000000000014"]

  node_instance_types = ["m7g.large"]
  node_capacity_type  = "ON_DEMAND"
  node_desired_size   = 3
  node_min_size       = 3
  node_max_size       = 6

  tags = {
    Environment = "prd"
  }
}

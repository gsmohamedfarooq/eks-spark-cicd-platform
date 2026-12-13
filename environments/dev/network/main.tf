provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "../../../modules/vpc"

  name               = "eks-platform-dev"
  vpc_cidr           = "10.20.0.0/16"
  availability_zones = var.availability_zones

  public_subnets = [
    "10.20.0.0/24",
    "10.20.1.0/24"
  ]

  private_subnets = [
    "10.20.10.0/24",
    "10.20.11.0/24"
  ]

  enable_nat_gateway = true

  # Shared tags for both EKS clusters.
  public_subnet_tags = {
    "kubernetes.io/cluster/eks-platform-dev-spark" = "shared"
    "kubernetes.io/cluster/eks-platform-dev-cicd"  = "shared"
  }

  private_subnet_tags = {
    "kubernetes.io/cluster/eks-platform-dev-spark" = "shared"
    "kubernetes.io/cluster/eks-platform-dev-cicd"  = "shared"
    "karpenter.sh/discovery"                       = "eks-platform-dev"
  }

  tags = {
    Environment = "dev"
    Project     = "eks-spark-cicd-platform"
    ManagedBy   = "Terraform"
  }
}

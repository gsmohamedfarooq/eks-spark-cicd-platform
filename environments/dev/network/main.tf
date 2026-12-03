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

  tags = {
    Environment = "dev"
    Project     = "eks-spark-cicd-platform"
    ManagedBy   = "Terraform"
  }
}

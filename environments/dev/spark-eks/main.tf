provider "aws" {
  region = var.aws_region
}

# Read shared VPC outputs from network state
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "tfstate-eks-platform-790266024590-ap-south-1"
    key    = "environments/dev/network/terraform.tfstate"
    region = var.aws_region
  }
}

locals {
  cluster_name = "eks-platform-dev-spark"

  common_tags = {
    Environment = "dev"
    Project     = "eks-spark-cicd-platform"
    ManagedBy   = "Terraform"
    Cluster     = local.cluster_name
  }
}

# IAM roles for Spark EKS
module "iam" {
  source = "../../../modules/iam"

  name_prefix = local.cluster_name
  tags        = local.common_tags
}

# Spark EKS cluster
module "eks" {
  source = "../../../modules/eks"

  cluster_name       = local.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids

  cluster_role_arn = module.iam.eks_cluster_role_arn
  node_role_arn    = module.iam.eks_node_role_arn

  node_instance_types = ["t3.large"]
  node_desired_size   = 1
  node_min_size       = 1
  node_max_size       = 2

  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true

  tags = local.common_tags

  # Ensure IAM policy attachments complete before EKS creation.
  depends_on = [module.iam]
}

module "karpenter" {
  source = "../../../modules/karpenter"

  cluster_name = local.cluster_name

  tags = local.common_tags

  depends_on = [
    module.eks
  ]
}

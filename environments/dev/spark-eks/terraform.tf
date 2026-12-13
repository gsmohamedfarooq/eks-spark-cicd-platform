terraform {
  required_version = ">= 1.11.0"

  backend "s3" {
    bucket       = "tfstate-eks-platform-790266024590-ap-south-1"
    key          = "environments/dev/spark-eks/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

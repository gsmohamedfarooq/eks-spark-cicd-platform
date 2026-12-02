
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "Globally unique Terraform state bucket"
  type        = string
  default     = "tfstate-eks-platform-790266024590-ap-south-1"
}


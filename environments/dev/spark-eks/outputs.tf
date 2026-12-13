output "cluster_name" {
  description = "Spark EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Spark EKS API endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_version" {
  description = "Spark EKS Kubernetes version"
  value       = module.eks.cluster_version
}

output "vpc_id" {
  description = "Shared VPC ID"
  value       = data.terraform_remote_state.network.outputs.vpc_id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = data.terraform_remote_state.network.outputs.private_subnet_ids
}

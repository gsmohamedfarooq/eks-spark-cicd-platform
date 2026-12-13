output "role_name" {
  description = "Pod Identity IAM role name"
  value       = aws_iam_role.this.name
}

output "role_arn" {
  description = "Pod Identity IAM role ARN"
  value       = aws_iam_role.this.arn
}

output "association_id" {
  description = "EKS Pod Identity association ID"
  value       = aws_eks_pod_identity_association.this.association_id
}

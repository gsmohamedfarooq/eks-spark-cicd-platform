output "interruption_queue_name" {
  description = "Karpenter interruption queue name"
  value       = aws_sqs_queue.karpenter.name
}

output "interruption_queue_arn" {
  description = "Karpenter interruption queue ARN"
  value       = aws_sqs_queue.karpenter.arn
}

output "interruption_queue_url" {
  description = "Karpenter interruption queue URL"
  value       = aws_sqs_queue.karpenter.url
}

output "event_rule_arns" {
  description = "Karpenter EventBridge rule ARNs"
  value       = {
    for name, rule in aws_cloudwatch_event_rule.karpenter :
    name => rule.arn
  }
}
output "controller_role_arn" {
  description = "Karpenter controller IAM role ARN"
  value       = aws_iam_role.controller.arn
}

output "controller_role_name" {
  description = "Karpenter controller IAM role name"
  value       = aws_iam_role.controller.name
}

output "node_role_arn" {
  description = "Karpenter node IAM role ARN"
  value       = aws_iam_role.node.arn
}

output "node_role_name" {
  description = "Karpenter node IAM role name"
  value       = aws_iam_role.node.name
}

output "controller_policy_arn" {
  description = "Karpenter controller IAM policy ARN"
  value       = aws_iam_policy.controller.arn
}

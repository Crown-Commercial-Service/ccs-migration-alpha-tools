output "aikido_role_arn" {
  value       = aws_iam_role.aikido-security-readonly-role[*].arn
  description = "ARN of the Aikido IAM role"
}

output "aikido_role_ecr_arn" {
  value       = aws_iam_role.aikido-security-ecr-readonly-role[*].arn
  description = "ARN of the Aikido ECR IAM role"
}

output "cloudquery_role_arn" {
  value       = aws_iam_role.cloudquery_role[*].arn
  description = "ARN of the CloudQuery IAM role"
}

variable "iam_monitor_enable_aikido_role" {
  type        = bool
  description = "Whether to enable the Aikido role"
  default     = false
}

variable "iam_monitor_enable_aikido_ecr_role" {
  type        = bool
  description = "Whether to enable the Aikido ECR role"
  default     = false
}

variable "iam_monitor_enable_cloudquery_role" {
  type        = bool
  description = "Whether to enable the CloudQuery role"
  default     = false
}

variable "iam_monitor_aikido_account_id" {
  type        = string
  description = "AWS account ID permitted to assume the Aikido role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_aikido_external_id" {
  type        = string
  description = "External ID required for Aikido to assume the role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_aikido_ecr_external_id" {
  type        = string
  description = "External ID required for Aikido to assume the role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_aikido_role_name" {
  type        = string
  description = "Name of the Aikido IAM role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_aikido_role_ecr_name" {
  type        = string
  description = "Name of the Aikido ECR IAM role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_cloudquery_aws_account_id" {
  type        = string
  description = "AWS account ID permitted to assume the CloudQuery role"
  default     = "TO_BE_FILLED"
}

variable "iam_monitor_cloudquery_external_id" {
  type        = string
  sensitive   = true
  description = "External ID required for CloudQuery to assume the role"
  default     = "TO_BE_FILLED"
}

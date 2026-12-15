#General Readonly role for Aikido
resource "aws_iam_role" "aikido-security-readonly-role" {
  count              = var.iam_monitor_enable_aikido_role ? 1 : 0
  name               = "gca_aikido_role"
  assume_role_policy = data.aws_iam_policy_document.aikido_trust.json
}

data "aws_iam_policy_document" "aikido_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.iam_monitor_aikido_account_id}:role/service-role/${var.iam_monitor_aikido_role_name}"]
    }

    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = [var.iam_monitor_aikido_external_id]
    }
  }
}

resource "aws_iam_role_policy_attachment" "aikido-managed-role" {
  count      = var.iam_monitor_enable_aikido_role ? 1 : 0
  policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
  role       = aws_iam_role.aikido-security-readonly-role[0].id
}

resource "aws_iam_role_policy" "aikido-security-policy" {
  count = var.iam_monitor_enable_aikido_role ? 1 : 0
  name  = "aikido-security-policy"
  role  = aws_iam_role.aikido-security-readonly-role[0].id

  policy = data.aws_iam_policy_document.aikido_policy.json
}

data "aws_iam_policy_document" "aikido_policy" {
  version = "2012-10-17"

  statement {
    effect = "Allow"
    actions = [
      "backup:ListBackupPlans",
      "backup:GetBackupPlan",
      "backup:ListProtectedResources",
      "batch:DescribeJobQueues",
      "budgets:ViewBudget",
      "ec2:GetSnapshotBlockPublicAccessState",
      "ec2:GetLaunchTemplateData",
      "ec2:GetEbsEncryptionByDefault",
      "eks:DescribeNodegroup",
      "eks:DescribeAddon",
      "eks:DescribeAddonConfiguration",
      "eks:DescribeIdentityProviderConfig",
      "eks:DescribePodIdentityAssociation",
      "lambda:GetFunction",
      "lambda:GetFunctionUrlConfig",
      "lambda:GetLayerVersion",
      "scheduler:GetSchedule",
      "scheduler:ListSchedules",
      "states:ListTagsForResource",
      "wafv2:GetRuleGroup"
    ]
    resources = ["*"]
  }

  statement {
    effect = "Deny"
    actions = [
      "rds:DownloadDBLogFilePortion",
      "ssm:GetParameter",
      "ssm:GetParameters",
      "ssm:GetParametersByPath",
      "ssm:GetParameterHistory",
      "secretsmanager:GetSecretValue",
      "secretsmanager:BatchGetSecretValue"
    ]
    resources = ["*"]
  }
}

#ECR Readonly role for Aikido
resource "aws_iam_role" "aikido-security-ecr-readonly-role" {
  count              = var.iam_monitor_enable_aikido_ecr_role ? 1 : 0
  name               = "gca_aikido_ecr_role"
  assume_role_policy = data.aws_iam_policy_document.aikido_ecr_trust.json
}

data "aws_iam_policy_document" "aikido_ecr_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${var.iam_monitor_aikido_account_id}:role/service-role/${var.iam_monitor_aikido_role_ecr_name}"]
    }

    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = [var.iam_monitor_aikido_ecr_external_id]
    }
  }
}

resource "aws_iam_role_policy" "aikido-security-ecr-policy" {
  count = var.iam_monitor_enable_aikido_ecr_role ? 1 : 0
  name  = "aikido-security-ecr-policy"
  role  = aws_iam_role.aikido-security-ecr-readonly-role[0].id

  policy = data.aws_iam_policy_document.aikido_ecr_policy.json
}

data "aws_iam_policy_document" "aikido_ecr_policy" {
  version = "2012-10-17"

  statement {
    effect = "Allow"
    actions = [
      "ecr:GetDownloadUrlForLayer",
      "ecr:BatchGetImage",
      "ecr:BatchCheckLayerAvailability",
      "ecr:ListImages",
      "ecr:DescribeImages",
      "ecr:DescribeRepositories",
      "ecr:DescribeRegistry",
      "ecr:GetAuthorizationToken",
      "ecr:ListTagsForResource"
    ]
    resources = ["*"]
  }
}

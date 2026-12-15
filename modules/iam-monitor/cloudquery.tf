resource "aws_iam_role" "cloudquery_role" {
  count              = var.iam_monitor_enable_cloudquery_role ? 1 : 0
  name               = "gca_cloudquery_role"
  description        = "CloudQuery Role for cross-account access"
  assume_role_policy = data.aws_iam_policy_document.cloudquery_trust.json
}

data "aws_iam_policy_document" "cloudquery_trust" {
  statement {
    sid     = "CloudQueryTrustAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [var.iam_monitor_cloudquery_aws_account_id]
    }

    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = [var.iam_monitor_cloudquery_external_id]
    }
  }
}

resource "aws_iam_policy" "cloudquery_policy" {
  count       = var.iam_monitor_enable_cloudquery_role ? 1 : 0
  name        = "gca-cloudquery-policy"
  description = "Allow CloudQuery access to account resources"
  policy      = data.aws_iam_policy_document.cloudquery_policy.json
}

data "aws_iam_policy_document" "cloudquery_policy" {
  version = "2012-10-17"

  statement {
    effect = "Deny"
    actions = [
      "cloudformation:GetTemplate",
      "dynamodb:GetItem",
      "dynamodb:BatchGetItem",
      "dynamodb:Query",
      "dynamodb:Scan",
      "ec2:GetConsoleOutput",
      "ec2:GetConsoleScreenshot",
      "ecr:BatchGetImage",
      "ecr:GetAuthorizationToken",
      "ecr:GetDownloadUrlForLayer",
      "kinesis:Get*",
      "lambda:GetFunction",
      "logs:GetLogEvents",
      "s3:GetObject",
      "sdb:Select*",
      "sqs:ReceiveMessage",
      "secretsmanager:GetSecretValue",
      "ssm:GetCommandInvocation",
      "ssm:GetParameter*"
    ]

    resources = ["*"]
  }
}

resource "aws_iam_role_policy_attachment" "cloudquery_policy" {
  count      = var.iam_monitor_enable_cloudquery_role ? 1 : 0
  role       = aws_iam_role.cloudquery_role[0].name
  policy_arn = aws_iam_policy.cloudquery_policy[0].arn
}

resource "aws_iam_role_policy_attachment" "cloudquery_readonly" {
  count      = var.iam_monitor_enable_cloudquery_role ? 1 : 0
  role       = aws_iam_role.cloudquery_role[0].name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

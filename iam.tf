# Allow The AWS Backup Service To Use This Role
data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# Build The Role And Link The Assume Role Policy To It
resource "aws_iam_role" "backup_restore" {
  name               = "backup-restore-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Name = "backup-restore-role"
  }
}

# Attach The Necessary AWS Managed Policies To This Role So It Can Do It's Job
resource "aws_iam_role_policy_attachments_exclusive" "policy_attachments" {
  role_name = aws_iam_role.backup_restore.name
  policy_arns = [
    data.aws_iam_policy.backup_backup.arn,
    data.aws_iam_policy.backup_restore.arn
  ]
}



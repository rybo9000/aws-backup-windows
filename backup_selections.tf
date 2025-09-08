# Create Weekly EC2 Backup Selection And Link It To A Tag
resource "aws_backup_selection" "windows_weekly_ec2_vss" {
  iam_role_arn = aws_iam_role.backup_restore.arn
  name         = "windows-weekly-ec2-vss-${var.aws_region}"
  plan_id      = aws_backup_plan.windows_weekly_ec2_vss.id

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "alk:backup"
    value = "windows-weekly-ec2-vss"
  }
}

# Create Weekly EBS Backup Selection And Link It To A Tag
resource "aws_backup_selection" "weekly_ebs" {
  iam_role_arn = aws_iam_role.backup_restore.arn
  name         = "weekly-ebs-${var.aws_region}"
  plan_id      = aws_backup_plan.weekly_ebs.id

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "alk:backup"
    value = "weekly-ebs"
  }
}

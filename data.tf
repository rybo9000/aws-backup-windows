data "aws_kms_key" "backup_key" {
  key_id = "alias/aws/backup"
}

data "aws_iam_policy" "backup_backup" {
  name = "AWSBackupServiceRolePolicyForBackup"
}

data "aws_iam_policy" "backup_restore" {
  name = "AWSBackupServiceRolePolicyForRestores"
}

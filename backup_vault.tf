resource "aws_backup_vault" "backup_vault" {
  name        = "backup-vault-${var.aws_region}"
  kms_key_arn = data.aws_kms_key.backup_key.arn
}
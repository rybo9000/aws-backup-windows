# Backup Entire Windows Server All Disks Weekly VSS Enabled
resource "aws_backup_plan" "windows_weekly_ec2_vss" {
  name = "windows-weekly-ec2-vss-${var.aws_region}"

  rule {
    rule_name                = "windows-weekly-ec2-vss-${var.aws_region}"
    target_vault_name        = aws_backup_vault.backup_vault.name
    schedule                 = "cron(0 18 ? * SUN *)"
    completion_window        = 1440
    enable_continuous_backup = false
    recovery_point_tags      = {}
    start_window             = 60

    lifecycle {
      delete_after = 30
    }
  }

  advanced_backup_setting {
    backup_options = {
      WindowsVSS = "enabled"
    }

    resource_type = "EC2"
  }
}

# Backup Singular EBS Volume Weekly
resource "aws_backup_plan" "weekly_ebs" {
  name = "weekly-ebs-${var.aws_region}"

  rule {
    rule_name                = "weekly-ebs-${var.aws_region}"
    target_vault_name        = aws_backup_vault.backup_vault.name
    schedule                 = "cron(0 18 ? * SUN *)"
    completion_window        = 1440
    enable_continuous_backup = false
    recovery_point_tags      = {}
    start_window             = 60

    lifecycle {
      delete_after = 30
    }
  }
}

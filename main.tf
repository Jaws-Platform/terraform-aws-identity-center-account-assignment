terraform {
  required_version = "= 1.13.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 6.73.0"
    }
  }
}

resource "aws_ssoadmin_account_assignment" "this" {
  instance_arn       = var.assignment.instance_arn
  permission_set_arn = var.assignment.permission_set_arn
  principal_id       = var.assignment.principal_id
  principal_type     = var.assignment.principal_type
  target_id          = var.assignment.member_account_id
  target_type        = "AWS_ACCOUNT"

  lifecycle {
    prevent_destroy = true
  }
}

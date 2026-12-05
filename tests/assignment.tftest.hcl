mock_provider "aws" {}

variables {
  assignment = {
    instance_arn          = "arn:aws:sso:::instance/ssoins-9aabbccddeeff012"
    permission_set_arn    = "arn:aws:sso:::permissionSet/ssoins-9aabbccddeeff012/ps-91aabbccddeeff09"
    principal_id          = "feed0010-0000-4000-8000-000000000011"
    principal_type        = "USER"
    member_account_id     = "345000000090"
    management_account_id = "345000000091"
  }
}

run "plan_member_assignment" {
  command = plan

  assert {
    condition = alltrue([
      aws_ssoadmin_account_assignment.this.instance_arn == var.assignment.instance_arn,
      aws_ssoadmin_account_assignment.this.permission_set_arn == var.assignment.permission_set_arn,
      aws_ssoadmin_account_assignment.this.principal_id == var.assignment.principal_id,
      aws_ssoadmin_account_assignment.this.principal_type == "USER",
      aws_ssoadmin_account_assignment.this.target_id == var.assignment.member_account_id,
      aws_ssoadmin_account_assignment.this.target_type == "AWS_ACCOUNT",
    ])
    error_message = "The resource must use exactly the supplied member-account tuple."
  }
}

run "reject_management_account" {
  command = plan

  variables {
    assignment = {
      instance_arn          = "arn:aws:sso:::instance/ssoins-9aabbccddeeff012"
      permission_set_arn    = "arn:aws:sso:::permissionSet/ssoins-9aabbccddeeff012/ps-91aabbccddeeff09"
      principal_id          = "feed0010-0000-4000-8000-000000000011"
      principal_type        = "USER"
      member_account_id     = "345000000091"
      management_account_id = "345000000091"
    }
  }

  expect_failures = [var.assignment]
}

run "reject_permission_set_from_another_instance" {
  command = plan

  variables {
    assignment = {
      instance_arn          = "arn:aws:sso:::instance/ssoins-9aabbccddeeff012"
      permission_set_arn    = "arn:aws:sso:::permissionSet/ssoins-1aabbccddeeff012/ps-91aabbccddeeff09"
      principal_id          = "feed0010-0000-4000-8000-000000000011"
      principal_type        = "USER"
      member_account_id     = "345000000090"
      management_account_id = "345000000091"
    }
  }

  expect_failures = [var.assignment]
}

terraform {
  required_version = "= 1.13.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 6.73.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "workforce_assignment" {
  source = "../.."

  assignment = {
    instance_arn          = "arn:aws:sso:::instance/ssoins-9aabbccddeeff012"
    permission_set_arn    = "arn:aws:sso:::permissionSet/ssoins-9aabbccddeeff012/ps-91aabbccddeeff09"
    principal_type        = "USER"
    principal_id          = "feed0010-0000-4000-8000-000000000011"
    member_account_id     = "345000000090"
    management_account_id = "345000000091"
  }
}

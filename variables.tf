variable "assignment" {
  description = "The reviewed Identity Center assignment tuple and organization management account exclusion."
  nullable    = false
  type = object({
    instance_arn          = string
    permission_set_arn    = string
    principal_id          = string
    principal_type        = string
    member_account_id     = string
    management_account_id = string
  })

  validation {
    condition = alltrue([
      can(regex("^[0-9]{12}$", var.assignment.member_account_id)),
      can(regex("^[0-9]{12}$", var.assignment.management_account_id)),
      var.assignment.member_account_id != var.assignment.management_account_id,
      contains(["USER", "GROUP"], var.assignment.principal_type),
      can(regex("^([0-9a-f]{10}-)?[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$", var.assignment.principal_id)),
      can(regex("^arn:[a-z0-9-]+:sso:::instance/ssoins-[a-zA-Z0-9-]+$", var.assignment.instance_arn)),
      can(regex("^arn:[a-z0-9-]+:sso:::permissionSet/ssoins-[a-zA-Z0-9-]+/ps-[a-zA-Z0-9-]+$", var.assignment.permission_set_arn)),
      startswith(var.assignment.permission_set_arn, "${replace(var.assignment.instance_arn, ":instance/", ":permissionSet/")}/"),
    ])
    error_message = "Supply a member account distinct from the management account, an existing typed principal ID and a permission set in the bound organization instance."
  }
}

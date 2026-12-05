# IAM Identity Center account assignment

This OpenTofu module manages one assignment of an existing Identity Center permission set and user or group to an existing AWS Organizations member account. It uses OpenTofu 1.13.11 and the AWS provider 6.73.0.

Supply the existing instance ARN, permission set ARN, principal type and ID, member account ID, and organization management account ID in `assignment`. The caller configures the AWS provider and state backend, verifies the organization and actual principal and permission set, and owns approval for the saved plan. Use the existing instance's region and a scoped assignment role.

The [standalone example](examples/standalone/main.tf) shows the input shape with fictional identifiers. Assignments produce the provider's `assignment_id` output. Keep the same reviewed tuple and state key on retry. The module protects the configured resource from planned destruction. The caller must review all plan actions, including plans that remove the module entirely.

Run the credential-free qualification from the module root.

```sh
tofu fmt -check -recursive
tofu init -backend=false -lockfile=readonly -input=false
tofu validate
tofu test
```

output "assignment_id" {
  description = "The AWS provider's ID for the verified account-assignment tuple."
  value       = aws_ssoadmin_account_assignment.this.id
}

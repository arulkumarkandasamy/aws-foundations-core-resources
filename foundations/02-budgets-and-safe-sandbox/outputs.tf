output "budget" {
  description = "Name of the budget, to find it in Billing and Cost Management."
  value       = aws_budgets_budget.sandbox.name
}

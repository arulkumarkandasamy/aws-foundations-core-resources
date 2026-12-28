# Session 2, AWS: a view of the sandbox, and a budget that warns before the bill does.
# The account comes from your sign-in (AWS_PROFILE).

provider "aws" {
  region = var.region

  default_tags {
    tags = var.tags
  }
}

# An AWS resource group contains nothing. It is a saved search: "everything with this tag, in this region".
resource "aws_resourcegroups_group" "sandbox" {
  name        = "learning-sandbox"
  description = "Everything with the tag project = ${var.tags.project}"

  resource_query {
    query = jsonencode({
      ResourceTypeFilters = ["AWS::AllSupported"]
      TagFilters          = [{ Key = "project", Values = [var.tags.project] }]
    })
  }
}

resource "aws_budgets_budget" "sandbox" {
  name         = "learning-sandbox"
  budget_type  = "COST"
  limit_amount = tostring(var.monthly_budget)
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  # Credits would hide what we use: the bill stays at zero until they are gone, and so would the alert.
  cost_types {
    include_credit = false
    include_refund = false
  }

  # Money already spent: a first warning, then the limit.
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 50
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }

  # Money that will be spent if the month goes on like this. This is the useful one: it comes early.
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

variable "monthly_budget" {
  description = "What the sandbox may cost in a month, in US dollars."
  type        = number
  default     = 10

  validation {
    condition     = var.monthly_budget > 0 && floor(var.monthly_budget) == var.monthly_budget
    error_message = "The budget must be a whole number above 0."
  }
}

variable "alert_email" {
  description = "Who gets the alerts. Set it with TF_VAR_alert_email, so that it is in no file."
  type        = string
  sensitive   = true # keeps the address off the screen in plan and apply

  validation {
    condition     = can(regex("^[^@ ]+@[^@ ]+\\.[^@ ]+$", var.alert_email))
    error_message = "This is not an email address."
  }
}

variable "region" {
  description = "AWS region of the resource group. The budget itself is global."
  type        = string
  default     = "eu-central-1"
}

variable "tags" {
  description = "Who owns this and what it is for."
  type        = map(string)
  default = {
    project = "learning"
    owner   = "platform-team"
  }
}

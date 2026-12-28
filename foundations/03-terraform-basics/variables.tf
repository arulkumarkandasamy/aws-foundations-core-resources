variable "region" {
  description = "AWS region."
  type        = string
  default     = "eu-central-1"
}

variable "tags" {
  description = "Change one of these in the demo, and look at the plan."
  type        = map(string)
  default = {
    project = "learning"
    session = "03"
  }
}

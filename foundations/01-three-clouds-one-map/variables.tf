variable "region" {
  description = "AWS region."
  type        = string
  default     = "eu-central-1"
}

variable "tags" {
  description = "Labels on every resource, so that we can find them and their cost."
  type        = map(string)
  default = {
    project = "learning"
    session = "01"
  }
}

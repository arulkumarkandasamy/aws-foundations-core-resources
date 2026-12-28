variable "name" {
  description = "Name of the bucket. It must be unique among all AWS customers."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.name))
    error_message = "Use 3 to 63 lower-case letters, digits and hyphens. The first and the last must not be a hyphen."
  }
}

variable "versioning" {
  description = "Keep the old version when a file is overwritten or deleted."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags of the bucket."
  type        = map(string)
  default     = {}
}

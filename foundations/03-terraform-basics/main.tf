# Session 3, AWS: provider, resource, module. The account comes from your sign-in (AWS_PROFILE).

provider "aws" {
  region = var.region
}

# Bucket names are unique in the whole world. Six random characters make a clash unlikely.
resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

module "bucket" {
  source = "./modules/private_bucket"

  name = "learn-terraform-${random_string.suffix.result}"
  tags = var.tags
}

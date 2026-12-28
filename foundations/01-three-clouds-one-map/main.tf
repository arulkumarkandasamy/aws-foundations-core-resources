# Session 1, AWS: read where we are, then put one free resource on the map.
# The account comes from your sign-in (AWS_PROFILE), so its id is in no file.

provider "aws" {
  region = var.region

  # Written on every resource, so that no resource can be without them.
  default_tags {
    tags = var.tags
  }
}

# --- Read: where am I? ---

data "aws_region" "here" {}

data "aws_availability_zones" "here" {
  state = "available"

  # Leaves out Local Zones, which are extra locations outside the region's data centres.
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

# --- Create: an empty network. It costs nothing. ---

# No group is needed: the account itself is the container.
# A VPC belongs to one region. Choose another region in the console, and it is gone from the list.
resource "aws_vpc" "map" {
  cidr_block = "10.20.0.0/16"

  # In AWS the name of a network is a tag.
  tags = { Name = "vpc-learn-map" }
}

# Offline: the provider is a stand-in. No sign-in, no cost, nothing is created.
mock_provider "aws" {}

variables {
  name = "learn-test"
}

run "private_by_default" {
  assert {
    condition = alltrue([
      aws_s3_bucket_public_access_block.this.block_public_acls,
      aws_s3_bucket_public_access_block.this.block_public_policy,
      aws_s3_bucket_public_access_block.this.ignore_public_acls,
      aws_s3_bucket_public_access_block.this.restrict_public_buckets,
    ])
    error_message = "All four switches against public access must be on."
  }
}

run "keeps_old_versions" {
  assert {
    condition     = aws_s3_bucket_versioning.this.versioning_configuration[0].status == "Enabled"
    error_message = "Versioning must be on unless somebody turns it off."
  }
}

run "versioning_can_be_turned_off" {
  variables {
    versioning = false
  }

  assert {
    condition     = aws_s3_bucket_versioning.this.versioning_configuration[0].status == "Suspended"
    error_message = "versioning = false must suspend it. AWS cannot switch it off once it was on."
  }
}

run "address_is_built_from_the_name" {
  assert {
    condition     = output.address == "s3://learn-test"
    error_message = "The address must contain the bucket's name."
  }
}

# This run passes only when Terraform refuses the name.
run "capital_letters_in_the_name_are_refused" {
  command = plan

  variables {
    name = "Learn-Test"
  }

  expect_failures = [var.name]
}

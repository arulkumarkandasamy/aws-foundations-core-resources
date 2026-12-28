# Session 3: Terraform, from the first line to a module

Session 3 of the [AWS sessions](../../README.md).

**Creates:** a private S3 bucket, through the small module in [modules/private_bucket](modules/private_bucket/).

**Cost:** an empty bucket is free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

Then search for the name in the output `bucket_name` under Amazon S3 in the console.

## Try it

1. Change `session` in `tags` in `variables.tf` and run `terraform plan`. Terraform changes the resource in place; it does not replace it.
2. On the bucket's Properties tab, suspend versioning by hand, and run `terraform plan` again. Terraform sees the difference and offers to put it back.
3. Run `aws s3 ls --no-sign-request` with the output `bucket_address`. Access is refused.

## Clean up

```bash
terraform destroy
```

AWS refuses to delete a bucket with files in it, old versions included. Empty it first.

# Session 1: Three clouds, one map

Session 1 of the [AWS sessions](../../README.md).

**Creates:** an empty VPC, `vpc-learn-map`. The output `where_am_i` shows the account, the region and its zones.

**Cost:** free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

## Look for

- A VPC belongs to one region. Choose another region in the console, and it is gone from the list.
- An account allows 5 VPCs in a region by default. This session adds one.

## Clean up

```bash
terraform destroy
```

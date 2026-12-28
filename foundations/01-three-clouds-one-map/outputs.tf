output "where_am_i" {
  description = "The place in AWS in which this configuration works. The account id is left out on purpose."
  value = {
    account = "the account of your sign-in"
    region  = data.aws_region.here.description
    zones   = data.aws_availability_zones.here.names
    network = aws_vpc.map.tags.Name
    scope   = "one region"
  }
}

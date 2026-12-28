output "name" {
  description = "Name of the bucket."
  value       = aws_s3_bucket.this.bucket
}

output "address" {
  description = "Address of the bucket. It answers only to those who may read it."
  value       = "s3://${aws_s3_bucket.this.bucket}"
}

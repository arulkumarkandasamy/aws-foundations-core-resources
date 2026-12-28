# A private place for files in AWS: an S3 bucket. AWS encrypts new buckets by itself.

resource "aws_s3_bucket" "this" {
  bucket = var.name
  tags   = var.tags
}

# Nobody can make the bucket or a file in it public.
resource "aws_s3_bucket_public_access_block" "this" {
  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = var.versioning ? "Enabled" : "Suspended"
  }
}

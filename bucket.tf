resource "aws_s3_bucket" "bucket" {
  bucket = var.bucket_name
  region = var.region
  tags   = local.tags
}

resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.bucket.id
  region = var.region


  versioning_configuration {
    status = "Enabled"
  }
}
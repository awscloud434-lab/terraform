provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "state" {
  bucket = "my-ec2-tfstate-2026-unique" # Globally unique name ivvandi
}

resource "aws_s3_bucket_versioning" "state_ver" {
  bucket = aws_s3_bucket.state.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_dynamodb_table" "locks" {
  name         = "terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
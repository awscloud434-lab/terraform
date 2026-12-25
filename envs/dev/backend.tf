terraform {
  backend "s3" {
    bucket         = "my-ec2-tfstate-2026-unique"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
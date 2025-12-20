terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.21.0"
    }
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws"{
  # Configuration options
  region = "us-east-1"
}

# resource "aws_s3_bucket" "bucket_info" {
#   bucket = "shrinath_aws_bucket_ghost_8nov2025_121pm"
# }

# resource "aws_s3_object" "bucket-data" {
#   bucket = aws_s3_bucket.bucket_info.bucket
#   source = "./DALLE.webp"
#   key    = "DALLE.webp"
# }


resource "aws_s3_bucket" "bucket_info" {
  # Use a DNS-compliant, globally unique name (lowercase, hyphens only)
  bucket = "shrinath-aws-bucket-ghost-${random_id.rand_id.hex}"
}

resource "aws_s3_object" "bucket_data" {
  bucket = aws_s3_bucket.bucket_info.bucket
  key    = "DALLE.webp"

  # Use path.module to be sure it's the file inside this Terraform module directory
  source = "${path.module}/DALLE.webp"

  # optional but useful: set content type for browsers/preview
  content_type = "image/webp"
}

resource "random_id" "rand_id" {
  byte_length = 7
}

output "random_id_output" {
  value = random_id.rand_id.hex
}
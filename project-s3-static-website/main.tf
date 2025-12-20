terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.21.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}

resource "random_id" "rand_id" {
  byte_length = 7
}

resource "aws_s3_bucket" "mywebapp_bucket" {
  # Use a DNS-compliant, globally unique name (lowercase, hyphens only)
  bucket = "mywebapp-bucket-${random_id.rand_id.hex}"
}

resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.mywebapp_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "allow_access_from_another_account" {
  bucket = aws_s3_bucket.mywebapp_bucket.id
  policy = jsonencode(
    {
      Version = "2012-10-17",
      Statement = [
        {
          Sid       = "PublicReadGetObject",
          Effect    = "Allow",
          Principal = "*",
          Action    = "s3:GetObject",
          Resource  = "arn:aws:s3:::${aws_s3_bucket.mywebapp_bucket.id}/*"
        }
      ]
    }
  )
}

resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.mywebapp_bucket.bucket
  key    = "index.html"

  # Use path.module to be sure it's the file inside this Terraform module directory
  source        = "${path.module}/index.html"
  content_type  = "text/html; charset=utf-8"
  cache_control = "no-cache, max-age=0"
}

resource "aws_s3_object" "styles_css" {
  bucket        = aws_s3_bucket.mywebapp_bucket.bucket
  key           = "styles.css"
  source        = "${path.module}/styles.css"
  content_type  = "text/css; charset=utf-8"
  cache_control = "max-age=31536000, public"
}

resource "aws_s3_bucket_website_configuration" "mywebapp" {
  bucket = aws_s3_bucket.mywebapp_bucket.id

  index_document {
    suffix = "index.html"
  }
}
output "random_id_output" {
  value = random_id.rand_id.hex
}

output "website_endpoint"{
  value = aws_s3_bucket_website_configuration.mywebapp.website_endpoint
}

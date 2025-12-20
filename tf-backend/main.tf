terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.19.0"
    }
  }
  backend "s3" {
    bucket = "shrinath-aws-bucket-ghost-9d13920c2ceda0"
    key    = "backend.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}

# resource "aws_instance" "myserver" {
#   ami           = "ami-0bdd88bd06d16ba03"
#   instance_type = "t2.micro"

#   tags = {
#     Name = "SampleServer"
#   }
# }

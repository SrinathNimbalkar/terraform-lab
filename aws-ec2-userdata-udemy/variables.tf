variable "aws_region" {
  default = "us-east-1"
  type = string
  description = "AWS region where resources will be created"
}

variable "ec2_instance_type" {
  default = "t3.micro"
}
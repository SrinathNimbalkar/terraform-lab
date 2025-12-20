output "aws_ec2_public_ip" {
  value = aws_instance.myserver.public_ip
}
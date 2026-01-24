data "aws_ami" "amazon_linux" {
  owners = ["amazon"]
  most_recent = true
  

  filter {
    name = "name"
    values = [ "amzn2-ami-hvm-*-x86_64-*" ]
    
  }
  filter {
    name = "architecture"
    values = [ "x86_64" ]
  }
  
  filter {
    name = "virtualization-type"
    values = [ "hvm" ]
  }
  
}

resource "aws_instance" "myserver" {
  ami = data.aws_ami.amazon_linux.id
  instance_type = var.ec2_instance_type
  vpc_security_group_ids = [ aws_security_group.web_sg.id ]
  user_data = file("${path.module}/userdata.sh")
}
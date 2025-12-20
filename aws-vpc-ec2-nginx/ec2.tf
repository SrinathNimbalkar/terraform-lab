# EC2 Instance For Nginx
resource "aws_instance" "nginxserver" {
  ami           = "ami-0ecb62995f68bb549"
  instance_type = "t3.nano"
  subnet_id     = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.nginx-sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    # User data scripts run as root, so no sudo needed
    apt update -y
    apt install nginx -y
    systemctl start nginx
    systemctl enable nginx
    echo "<h1>Hello from Terraform NGINX Server!</h1>" | tee /var/www/html/index.html
  EOF

  tags = {
    Name = "NginxServer"
  }
}
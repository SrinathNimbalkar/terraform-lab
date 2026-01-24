#!/bin/bash
# 1. Update the system packages
yum update -y

# 2. Install Nginx via Amazon Linux Extras (standard for Amazon Linux 2)
amazon-linux-extras install nginx1 -y

# 3. Start Nginx and enable it to launch on every boot
systemctl start nginx
systemctl enable nginx

# 4. Create a custom web page in the default Nginx directory
echo "<h1>Welcome to Nginx on Amazon Linux 2</h1>" |  tee /usr/share/nginx/html/index.html

# 5. Ensure correct permissions for the web directory
chmod 644 /usr/share/nginx/html/index.html

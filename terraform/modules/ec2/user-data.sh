#!/bin/bash
yum update -y
yum install -y httpd

echo "<h1>3-Tier App Running 🚀</h1>" > /var/www/html/index.html

systemctl start httpd
systemctl enable httpd
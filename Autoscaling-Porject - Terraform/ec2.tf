resource "aws_launch_template" "web" {
name_prefix  = "web-"
image_id     = "ami-0c02fb55956c7d316"
instance_type = "t2.micro"

vpc_security_group_ids = [aws_security_group.web.id]

user_data = base64encode("#!/bin/bash\nyum update -y\nyum install -y httpd\nsystemctl start httpd\nsystemctl enable httpd\necho '<h1>Auto Scaling Web Server</h1>' > /var/www/html/index.html")

tag_specifications {
resource_type = "instance"
tags = {
Name = "web-server"
   }
  }
}


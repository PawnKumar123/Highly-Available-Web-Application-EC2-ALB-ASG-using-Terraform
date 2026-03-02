resource "aws_launch_template" "web" {
  name_prefix   = "web-template"
  image_id      = "ami-0d16415f0e2dc4b80"


 instance_type = "t2.micro"

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  user_data = base64encode(<<EOF
              #!/bin/bash
              yum install httpd -y
              systemctl start httpd
              systemctl enable httpd
              echo "Hello from ASG instance" > /var/www/html/index.html
              EOF
  )
}

#default VPC
data "aws_vpc" "default" {
  default = true
}

#create sg
resource "aws_security_group" "my_sg" {
  name = "my_security_group"
  vpc_id = data.aws_vpc.default.id

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my_sg"
  }
}

#create a tg
resource "aws_lb_target_group" "my_tg" {
  name = "tg"
  port = 80
  protocol = "HTTP"
  vpc_id = data.aws_vpc.default.id
  health_check {
    path = "/"
  }
}

#create alb
resource "aws_lb" "alb" {
  name = "alb"
  load_balancer_type = "application"
  internal = false
  security_groups = [aws_security_group.my_sg.id]
  subnets = [
    "subnet-0840cb6602237332d",
    "subnet-0e9e456dfe0ce01ca"
  ]
  tags = {
    Name = "alb"
  }
}

#create a listener
resource "aws_lb_listener" "lb_listener" {
  port = 80
  protocol = "HTTP"
  load_balancer_arn = aws_lb.alb.arn
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.my_tg.arn
  }
}

#create a lt
resource "aws_launch_template" "my_lt" {
  name_prefix = "webtemplate"
  image_id = "ami-004dd039b50a07bdf"
  key_name = "adarsh"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  user_data = filebase64("./user_data.sh")
}

#create asg
resource "aws_autoscaling_group" "my_asg" {
  name = "my_asg"
  desired_capacity = 2
  min_size = 1
  max_size = 5
  target_group_arns = [aws_lb_target_group.my_tg.arn]
  health_check_type = "ELB"
  vpc_zone_identifier = [
    "subnet-0840cb6602237332d",
    "subnet-0e9e456dfe0ce01ca"
  ]

  launch_template {
    id = aws_launch_template.my_lt.id
    version = "$Latest"
  }
}
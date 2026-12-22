resource "aws_security_group" "my_sg" {
  name = var.sg_name
  vpc_id = var.vpc_id

  ingress {
    from_port = var.sg_port
    to_port = var.sg_port
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my_sg"
  }
}
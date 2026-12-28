resource "aws_instance" "ec2" {
  ami = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name = "adarsh"
  tags = {
    Name = "ec2-server"
  }
}
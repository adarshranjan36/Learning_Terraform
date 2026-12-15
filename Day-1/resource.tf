resource "aws_instance" "my_ec2" {
  ami = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name = "adarsh"
  vpc_security_group_ids = ["sg-043e5af459e388753"]
  tags = {
    Name = "Terra-Server"
  }
}

resource "aws_s3_bucket" "my_s3" {
    bucket = "adarshcbz.space"
    tags = {
        Name = "adarshcbz.space"
    }
}
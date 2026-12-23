resource "aws_instance" "ec2" {
  for_each = tomap({
    server-1 = "t3.micro"
    server-2 = "c7i-flex.large"
    server-3 = "t3.small"
  })
  ami = "ami-004dd039b50a07bdf"
  instance_type = each.value
  key_name = "adarsh"
  tags = {
    Name = each.key
  }
}
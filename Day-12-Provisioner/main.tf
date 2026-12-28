data "aws_vpc" "default" {
  default = true
}
data "aws_security_group" "default" {
    name = "default"
  vpc_id = data.aws_vpc.default.id
}

resource "aws_instance" "example" {
  ami = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name = "adarsh"
  vpc_security_group_ids = [data.aws_security_group.default.id]

  provisioner "file" {
    source = "hello.txt"
    destination = "/home/ubuntu/hello.txt"
  }
  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ip.txt"
  }
  connection {
    type = "ssh"
    user = "ubuntu"
    private_key = file("${path.module}/adarsh.pem")
    host = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [ 
        "sudo apt update -y",
        "sudo apt install apache2 -y",
        "sudo systemctl start apache2",
        "sudo systemctl enable apache2"
     ]
  }
}

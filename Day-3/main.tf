#We are fetching information about an existing VPC.
data "aws_vpc" "myVPC" {
  default = true
}

resource "aws_security_group" "sg" {
  name = "my_security_group"
  vpc_id = data.aws_vpc.myVPC.id

#Ingress Rules (Inbound Traffic)
  ingress {
    from_port = 80   #Starting port number.
    to_port = 80     #Ending port number.
    protocol = "tcp"    #	Network protocol.
    cidr_blocks = ["0.0.0.0/0"]     #IP addresses allowed to access the instance.
  }
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

#Egress Rules (Outbound Traffic)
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

resource "aws_instance" "ec2" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = [aws_security_group.sg.id]
    depends_on = [aws_security_group.sg]  #explicit dependency -> if the security group will create then only the instance will.
    user_data = file("./user_data.sh")
    tags = {
      Name = "My-Server"
    }
}
variable "ami" {
  default = "ami-004dd039b50a07bdf"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  default = "adarsh"
}

variable "sg" {
  default = "sg-043e5af459e388753"
}

variable "volume_size" {
  default = "15"
}

variable "volume_type" {
  default = "gp3"
}
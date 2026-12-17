variable "ami" {
  default = "ami-004dd039b50a07bdf"
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
variable "public_cidr" {
  default = "10.0.0.0/20"
}
variable "public_az" {
  default = "us-west-2a"
}
variable "private_cidr" {
  default = "10.0.16.0/20"
}
variable "private_az" {
  default = "us-west-2b"
}
variable "instance_type" {
  default = "t3.micro"
}
variable "key_name" {
  default = "adarsh"
}
variable "volume_size" {
  default = 10
}
variable "volume_type" {
  default = "gp3"
}
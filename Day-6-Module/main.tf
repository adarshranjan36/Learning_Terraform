module "vpc" {
  source = "./Module/vpc"
  vpc_cidr = "10.0.0.0/16"
  public_cidr = "10.0.0.0/22"
  private_cidr = "10.0.4.0/22"
  public_az = "us-west-2a"
  private_az = "us-west-2b"
  sg_name = "my_security_group"
  http_port = 80
}

module "ec2" {
  source = "./Module/ec2"
  ami = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name = "adarsh"
  public_subnet = module.vpc.public_subnet_id
  private_subnet = module.vpc.private_subnet_id
  sg_id = module.vpc.sg_id
}
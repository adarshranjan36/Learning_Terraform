variable "cluster_name" {
  default = "my-eks-cluster"
}
variable "kubernetes_version" {
  default = "1.36"
}
variable "instance_type" {
  default = "c7i-flex.large"
}
variable "desired_size" {
  default = 2
}
variable "minimum_size" {
  default = 1
}
variable "maximum_size" {
  default = 3
}
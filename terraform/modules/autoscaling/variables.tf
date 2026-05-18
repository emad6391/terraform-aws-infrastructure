variable "name" {}
variable "vpc_id" {}

variable "private_subnets" {
  type = list(string)
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ami" {}

variable "alb_sg" {}
variable "target_group_arn" {}
variable "instance_profile" {}
variable "desired_capacity" {
  default = 2
}
variable "max_size" {
  default = 4
}
variable "min_size" {
  default = 1
}
variable "email" {
  default = ""
}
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
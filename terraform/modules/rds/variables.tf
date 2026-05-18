variable "name" {}
variable "vpc_id" {}

variable "private_subnets" {
  type = list(string)
}


variable "db_name" {
  default = "appdb"
}

variable "username" {}
variable "password" {
  sensitive = true
}
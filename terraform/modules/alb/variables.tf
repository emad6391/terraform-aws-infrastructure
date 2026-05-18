variable "name" {}
variable "vpc_id" {}

variable "public_subnets" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}


variable "domain_name" {
  type = string
}
variable "hosted_zone_id" {
  type = string
}
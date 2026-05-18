resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-rds-subnet"
  subnet_ids = var.private_subnets
}
resource "aws_db_instance" "this" {
  identifier = "${var.name}-rds"

  engine         = "mysql"
  instance_class = "db.t3.micro"

  allocated_storage = 20

  db_name  = var.db_name
  username = var.username
  password = var.password

  db_subnet_group_name   = aws_db_subnet_group.this.name

  skip_final_snapshot = true

  publicly_accessible = false
}
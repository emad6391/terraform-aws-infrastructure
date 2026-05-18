resource "aws_instance" "this" {
  ami           = var.ami
  instance_type = var.instance_type

  subnet_id = var.private_subnets[0]

  vpc_security_group_ids = [aws_security_group.ec2.id]

  user_data = file("${path.module}/user-data.sh")

  tags = {
    Name = "${var.name}-ec2"
  }
}
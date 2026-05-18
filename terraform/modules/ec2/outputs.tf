output "instance_id" {
  value = aws_instance.this.id
}

output "ec2_sg" {
  value = aws_security_group.ec2.id
}
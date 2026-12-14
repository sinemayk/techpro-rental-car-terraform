# modules/network/outputs.tf
output "alb_sg_id" {
  value = aws_security_group.alb-sg.id
}

output "ec2_sg_id" {
  value = aws_security_group.ec2-sg.id
}

output "db_sg_id" {
  value = aws_security_group.db-sg.id
}
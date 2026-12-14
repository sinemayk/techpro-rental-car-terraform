output "launch_template_id" {
  value = aws_launch_template.rental-lt.id
}

output "asg_name" {
  value = aws_autoscaling_group.app-asg.name
}
output "alb_dns_name" {
  value = aws_alb.app-lb.dns_name
}

output "alb_zone_id" {
  value = aws_alb.app-lb.zone_id
}

output "alb_subnets" {
  value = aws_alb.app-lb.subnets
}

output "target_group_arn" {
  value = aws_alb_target_group.app-lb-tg.arn
}

output "record_fqdn" {
  value = aws_route53_record.rental.fqdn
}
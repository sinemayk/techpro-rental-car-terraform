output "dns-name" {
  value = "http://${module.alb.alb_dns_name}"
}

output "websiteurl" {
  value = "http://${module.alb.record_fqdn}"
}
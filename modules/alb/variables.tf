variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "alb_sg_id" {
  type = string
}

variable "route53_zone_id" {
  type = string
}

variable "record_name" {
  type = string
}
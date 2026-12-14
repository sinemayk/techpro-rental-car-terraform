variable "ami_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type = string
}

variable "ec2_sg_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "git_user" {
  type = string
}

variable "repo_name" {
  type = string
}

variable "app_name" {
  type = string
}

variable "git_token" {
  type      = string
  sensitive = true
}

variable "domain_name" {
  type = string
}

variable "tag" {
  type = string
}

variable "env_file_dependency" {
  type    = any
  default = null
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type = string
}
variable "db_host" { type = string }

variable "secret-key" {
  type        = string
  description = "Flask application SECRET_KEY"
  sensitive   = true
}
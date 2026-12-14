variable "repo-name" {
  type        = string
  description = "GitHub repository name"
}

variable "git-user" {
  type        = string
  description = "GitHub username"
}

variable "app-name" {
  type        = string
  description = "Application and systemd/nginx service name"
}

variable "key-name" {
  type        = string
  description = "AWS EC2 key pair name"
}

variable "domain-name" {
  type        = string
  description = "Full domain name for the application (e.g. rentalcar.sinem.click)"
}

variable "hosted-zone" {
  type        = string
  description = "Route 53 hosted zone domain name (e.g. sinem.click)"
}

variable "dbname" {
  type        = string
  description = "RDS MySQL database name"
}

variable "dbuser" {
  type        = string
  description = "RDS MySQL master username"
}

variable "dbsifre" {
  type        = string
  description = "RDS MySQL master password"
  sensitive   = true
}

variable "secret-key" {
  type        = string
  description = "Flask application SECRET_KEY"
  sensitive   = true
}
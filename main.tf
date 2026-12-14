locals {
  tag = "rental"
}

resource "github_repository_file" "env_file" {
  repository     = var.repo-name
  file           = "dbendpoint"
  content        = "DB_HOST=${module.rds.db_endpoint}"
  commit_message = "Update .env file"
  branch         = "main"
}

module "network" {
  source = "./modules/network"
  vpc_id = data.aws_vpc.default.id
  tag    = local.tag
}

module "rds" {
  source      = "./modules/rds"
  subnet_ids  = data.aws_subnets.defaultsubnets.ids
  db_sg_id    = module.network.db_sg_id
  db_name     = var.dbname
  db_user     = var.dbuser
  db_password = var.dbsifre
  tag         = local.tag
}

module "alb" {
  source          = "./modules/alb"
  vpc_id          = data.aws_vpc.default.id
  subnet_ids      = data.aws_subnets.defaultsubnets.ids
  alb_sg_id       = module.network.alb_sg_id
  route53_zone_id = data.aws_route53_zone.selected.zone_id
  record_name     = "rentalcar.${var.hosted-zone}"
}

module "compute" {
  source              = "./modules/compute"
  ami_id              = data.aws_ami.ubuntu_24.id
  key_name            = var.key-name
  ec2_sg_id           = module.network.ec2_sg_id
  target_group_arn    = module.alb.target_group_arn
  subnet_ids          = module.alb.alb_subnets
  git_user            = var.git-user
  repo_name           = var.repo-name
  app_name            = var.app-name
  git_token           = data.aws_ssm_parameter.rental.value
  domain_name         = var.domain-name
  tag                 = local.tag
  env_file_dependency = github_repository_file.env_file
  db_user     = var.dbuser
  db_password = var.dbsifre
  db_name     = var.dbname
  db_host = module.rds.db_endpoint
  secret-key = var.secret-key
}

# resource "aws_s3_bucket" "tf-remote-state" {
#   bucket = "contactlist-backend-techpro"
#
#   force_destroy = true
# }
#
# resource "aws_s3_bucket_server_side_encryption_configuration" "mybackend" {
#   bucket = aws_s3_bucket.tf-remote-state.bucket
#
#   rule {
#     apply_server_side_encryption_by_default {
#       sse_algorithm = "AES256"
#     }
#   }
# }
#
# resource "aws_s3_bucket_versioning" "versioning_backend_s3" {
#   bucket = aws_s3_bucket.tf-remote-state.id
#   versioning_configuration {
#     status = "Enabled"
#   }
# }
#
# resource "aws_dynamodb_table" "tf-remote-state-lock" {
#   hash_key = "LockID"
#   name     = "tf-s3-app-lock"
#   attribute {
#     name = "LockID"
#     type = "S"
#   }
#   billing_mode = "PAY_PER_REQUEST"
# }
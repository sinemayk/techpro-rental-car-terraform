locals {
  rendered_userdata = templatefile("${path.module}/userdata.sh", {
    USER        = var.git_user
    REPO        = var.repo_name
    APP_NAME    = var.app_name
    APP_USER    = "ubuntu"
    APP_GROUP   = "ubuntu"
    APP_DIR     = "/home/ubuntu/${var.repo_name}"
    GIT_TOKEN   = var.git_token
    DOMAIN_NAME = var.domain_name
    DB_USER     = var.db_user
    DB_PASSWORD = var.db_password
    DB_NAME     = var.db_name
    DB_HOST     = var.db_host
    SECRET_KEY  = var.secret-key
    
  })
}

resource "aws_launch_template" "rental-lt" {
  name                   = "rental-lt"
  image_id               = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.ec2_sg_id]
  user_data              = base64encode(local.rendered_userdata)

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.tag}-LaunchTemplate"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_autoscaling_group" "app-asg" {
  max_size                  = 3
  min_size                  = 1
  desired_capacity          = 2
  name                      = "rental-asg"
  health_check_grace_period = 60
  health_check_type         = "ELB"
  target_group_arns         = [var.target_group_arn]
  vpc_zone_identifier       = var.subnet_ids

  launch_template {
    id      = aws_launch_template.rental-lt.id
    version = aws_launch_template.rental-lt.latest_version
  }

  depends_on = [var.env_file_dependency]
}
# modules/rds/main.tf
resource "aws_db_subnet_group" "default" {
  name       = "rental"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.tag}-subnet group"
  }
}

resource "aws_db_instance" "db-server" {
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  vpc_security_group_ids = [var.db_sg_id]
  allow_major_version_upgrade = false
  auto_minor_version_upgrade  = true
  backup_retention_period     = 0
  db_subnet_group_name        = aws_db_subnet_group.default.name
  identifier                  = "rental-app-db"
  db_name                     = var.db_name
  engine                      = "mysql"
  engine_version              = "8.4.5"
  username                    = var.db_user
  password                    = var.db_password
  monitoring_interval         = 0
  multi_az                    = false
  port                        = 3306
  publicly_accessible         = false
  skip_final_snapshot         = true
}
resource "aws_security_group" "alb-sg" {
  name   = "ALBSecurityGroup"
  vpc_id = var.vpc_id
  tags = {
    Name = "${var.tag}-ALBSecurityGroup"
  }

  ingress {
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "ec2-sg" {
  name   = "WebServerSecurityGroup"
  vpc_id = var.vpc_id
  tags = {
    Name = "${var.tag}-WebServerSecurityGroup"
  }

  ingress {
    from_port       = 80
    protocol        = "tcp"
    to_port         = 80
    security_groups = [aws_security_group.alb-sg.id]
  }

  ingress {
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "db-sg" {
  name   = "RDSSecurityGroup"
  vpc_id = var.vpc_id
  tags = {
    Name = "${var.tag}-RDSSecurityGroup"
  }

  ingress {
    security_groups = [aws_security_group.ec2-sg.id]
    from_port       = 3306
    protocol        = "tcp"
    to_port         = 3306
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }
}
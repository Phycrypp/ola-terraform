terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ECR Repository
resource "aws_ecr_repository" "olabrows" {
  name                 = "${var.project_name}-site"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Project     = var.project_name
    Environment = "production"
  }
}

# Security Group
resource "aws_security_group" "olabrows" {
  name        = "launch-wizard-2"
  description = "launch-wizard-2 created 2026-02-23T07:05:56.318Z"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Project = var.project_name
  }
}

# Blue EC2 Instance
resource "aws_instance" "blue" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = "${var.project_name}-blue"
    Project     = var.project_name
    Environment = "blue"
  }
}

# Green EC2 Instance
resource "aws_instance" "green" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = "${var.project_name}-green"
    Project     = var.project_name
    Environment = "green"
  }
}

# Route 53 Zone
data "aws_route53_zone" "olabrows" {
  name = var.domain_name
}


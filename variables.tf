variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  default     = "olabrows"
}

variable "domain_name" {
  description = "Domain name"
  default     = "olabrows.store"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI"
  default     = "ami-0f3caa1cf4417e51b"
}

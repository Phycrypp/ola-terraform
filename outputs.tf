output "blue_server_ip" {
  description = "Blue server public IP"
  value       = aws_instance.blue.public_ip
}

output "green_server_ip" {
  description = "Green server public IP"
  value       = aws_instance.green.public_ip
}

output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.olabrows.repository_url
}


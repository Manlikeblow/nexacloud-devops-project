output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.devops_server.id
}

output "public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.devops_server.public_ip
}

output "public_dns" {
  description = "EC2 public DNS"
  value       = aws_instance.devops_server.public_dns
}

output "ami_id" {
  description = "Amazon Machine Image ID"
  value       = data.aws_ami.amazon_linux.id
}
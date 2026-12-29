provider "aws" {
  region = "eu-west-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Get the default AWS VPC
data "aws_vpc" "default" {
  default = true
}

# Create a security group
resource "aws_security_group" "devops_server_sg" {
  name        = "NexaCloud-DevOps-SG"
  description = "Security group for NexaCloud EC2 server"
  vpc_id      = data.aws_vpc.default.id

  # Allow SSH access from your IP only
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }

  # Allow HTTP traffic
  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "NexaCloud-DevOps-SG"
    Project = "NexaCloud"
  }
}
resource "aws_instance" "devops_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  key_name = aws_key_pair.devops_key.key_name

  vpc_security_group_ids = [
    aws_security_group.devops_server_sg.id
  ]

  tags = {
    Name        = "NexaCloud-DevOps-Server"
    Environment = "Development"
    Project     = "NexaCloud"
  }
}
resource "aws_key_pair" "devops_key" {
  key_name   = "NexaCloud-DevOps-Keypair"
  public_key = file(pathexpand("~/.ssh/NexaCloud-DevOps-Key.pub"))
}
resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = "Welcome to ${var.project_name}"
}
resource "aws_ecr_repository" "nexacloud" {
  name                 = "nexacloud-app"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name    = "NexaCloud-ECR"
    Project = "NexaCloud"
  }
}
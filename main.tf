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

resource "aws_instance" "devops_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  tags = {
    Name        = "NexaCloud-DevOps-Server"
    Environment = "Development"
    Project     = "NexaCloud"
  }
}
resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = "Welcome to ${var.project_name}"
}
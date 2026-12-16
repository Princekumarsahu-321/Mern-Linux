terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.5"
    }
  }
}

# AWS Provider
provider "aws" {
  region  = "ap-south-1"
  profile = "prince-devops"
}

# Get latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Get your current public IP for SSH access
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

# Security Group
resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-sg"
  description = "Allow SSH from my IP and HTTP traffic"

  # SSH access only from your public IP
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${chomp(data.http.my_ip.response_body)}/32"]
  }

  # HTTP access
  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Terraform-EC2-SG"
    Environment = "Development"
  }
}

# EC2 Instance
resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  # Set your existing AWS EC2 key pair name using terraform.tfvars
  key_name = var.key_pair_name != "" ? var.key_pair_name : null

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name        = "Terraform-EC2-Demo"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}

# SSH Key Pair Variable
variable "key_pair_name" {
  description = "Existing EC2 key pair name in ap-south-1"
  type        = string
  default     = ""
}

# Outputs
output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.web_server.id
}

output "ec2_public_ip" {
  description = "EC2 Public IP"
  value       = aws_instance.web_server.public_ip
}

output "ec2_public_dns" {
  description = "EC2 Public DNS"
  value       = aws_instance.web_server.public_dns
}

output "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}

output "ssh_command" {
  description = "SSH connection command (requires key pair)"
  value       = var.key_pair_name != "" ? "ssh -i <your-private-key.pem> ec2-user@${aws_instance.web_server.public_ip}" : "No key pair configured. SSH login unavailable."
}


terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "prince-devops"
}

# Create the EC2 Instance
resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro" # Free tier eligible
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  # key_name             = "your-key-pair-name" # Uncomment and add your AWS Key Pair name to SSH

  tags = {
    Name = "Terraform-EC2-Demo"
  }
}

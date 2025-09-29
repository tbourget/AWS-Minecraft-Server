terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Launch the EC2 Instance
resource "aws_instance" "basic_server" {
  ami                    = "ami-08982f1c5bf93d976" 
  instance_type          = "t3.micro"

  tags = {
    Name = "Basic-Terraform-Server"
  }
}

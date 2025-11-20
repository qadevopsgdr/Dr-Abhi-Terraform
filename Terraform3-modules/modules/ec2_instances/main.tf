terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.21.0"
    }
  }
}

provider "aws" {
  region="ap-south-1"
}
resource "aws_instance" "ec2-label" {
  ami               = var.ami-value
  availability_zone = "ap-south-1a"
  associate_public_ip_address = true
  instance_type     = var.instance_type_value

  subnet_id = var.subnet_id_value
  tags = {
    Name="Dr-tf-ec2-19th nov"
    Env="Dev"
    Project="Dr-Accush"
  }

}
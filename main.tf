terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "5.0"
    }
  }
}

provider "aws"{
    region= "ap-south-1"
}


resource "aws_instance" "demo-instance" {
  ami = "ami-0f65bf021ed19be40"
  instance_type = "t3.micro"
  associate_public_ip_address = true
  
  tags = {
    Name = "demo-instance-jenkins"
    ManagedBy = "Jenkins"
  }
}


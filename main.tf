terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.12.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "first"{
    ami = "ami-0b09ffb6d8b58ca91"
    instance_type = "t2.micro"

    tags = {
        Name = "via_terraform"
    }
}

output "ami"{
    value = aws_instance.first.ami
}

output "pubic_ip"{
    value = aws_instance.first.public_ip
}

output "private_ip"{
    value = aws_instance.first.private_ip
}
output "az"{
    value = aws_instance.first.availability_zone
}
terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "ap-south-1"
}

resource "aws_instance" "example" {
    ami           = "ami-05d2d839d4f73aafb"
    instance_type = "m7i-flex.large"
    key_name = "ansible-key-3"

    tags = {
        Name = "example-instance"
    }
}


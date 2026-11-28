provider "aws" {}

variable "subnet_cidr_block" {
    description = "subnet cidr block"
}

resource "aws_vpc" "development_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "development"
    }
}

variable avail_zone {}

resource "aws_subnet" "dev_subnet-1" {
    vpc_id = aws_vpc.development_vpc.id
    cidr_block = var.subnet_cidr_block
    availability_zone = var.avail_zone
    tags = {
        Name = "subnet-1-dev"
    }
}
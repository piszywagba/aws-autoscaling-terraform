terraform {
required_providers {
aws = {
source = "hashicorp/aws"
version = "~> 5.0"
    }
  }
}
provider "aws" {
region = "us-east-1"
}
resource "aws_vpc" "main" {
cidr_block = "10.0.0.0/16"
tags = {
Name = "autoscaling-vpc"
  }
}
resource "aws_subnet" "subnet1" {
vpc_id = aws_vpc.main.id
cidr_block = "10.0.1.0/24"
availability_zone = "us-east-1a"
map_public_ip_on_launch = true
tags = {
Name = "subnet-1"
}
}


resource "aws_subnet" "subnet2" {
vpc_id = aws_vpc.main.id
cidr_block = "10.0.2.0/24"
availability_zone = "us-east-1b"
map_public_ip_on_launch = true
tags = {
Name = "subnest-2"
}
}


resource "aws_internet_gateway" "main" {
vpc_id = aws_vpc.main.id
tags = {
Name = "autoscaling-igw"
}
}


resource "aws_route_table" "main" {
vpc_id = aws_vpc.main.id
route {
cidr_block = "0.0.0.0/0"
gateway_id = aws_internet_gateway.main.id

}

tags = {
Name = "autoscaling-rt"
}
}


resource "aws_route_table_association" "subnet1" {
subnet_id      = aws_subnet.subnet1.id
route_table_id = aws_route_table.main.id
}
resource "aws_route_table_association" "subnet2" {
subnet_id      = aws_subnet.subnet2.id
route_table_id = aws_route_table.main.id
}

resource "aws_security_group" "web" {
name    = "web-sg"
description = "Allow web traffic"
vpc_id     = aws_vpc.main.id


ingress {
from_port    = 80
to_port      = 80
protocol     = "tcp"
cidr_blocks   = ["0.0.0.0/0"]
}


egress {
from_port    = 0
to_port      = 0
protocol     = "-1"
cidr_blocks  = ["0.0.0.0/0"]
}
tags  = {
Name  = "web-sg"

 }
}   

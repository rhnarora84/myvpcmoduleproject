# terraform-aws-vpc

## Overview
This Terraform module helps you create a custom VPC with CIDR block of your own choice. It also creates multiple subnets (public and private), and an Internet Gateway to be linked with the public subnets.


 ## Features
 - Creates a VPC with a specified CIDR block
 - Creates public and private subnets
 - Create an Internet Gateway for public subnets
 - Create and configure route tables for public subnets


 ## Usage
 ```
provider "aws" {
    region = "eu-central-1" # Replace with your desired AWS region
  
}

module "vpc" {
    source = "./modules/vpc"
    vpc_config = {
        cidr = "10.0.0.0/16"
        name = "your_vpc_name"
    
    }
subnet_config = {
    "public_subnet_1" = {
        cidr_block = "10.0.1.0/24"
        name = "public_subnet_01"
        availability_zone = "eu-central-1a"
        public = true # Indicating this is a public subnet

}

    "public_subnet_2" = {
        cidr_block = "10.0.2.0/24"
        name = "public_subnet_02"
        availability_zone = "eu-central-1a"
        public = true # Indicating this is a public subnet
}

    "private_subnet" = {
        cidr_block = "10.0.3.0/24"
        name = "private_subnet"
        availability_zone = "eu-central-1b"

}

}
}

 ```
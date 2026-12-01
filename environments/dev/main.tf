terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

locals {
  project_name = "freshfood"
  name_prefix  = "${local.project_name}-${var.environment}"
}

# VPC
module "vpc" {
  source      = "../../modules/vpc"
  vpc_cidr    = var.vpc_cidr
  vpc_name    = "${local.name_prefix}-vpc"
  environment = var.environment
}

# Subnets
module "public_subnet" {
  source            = "../../modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.public_subnet_cidr
  availability_zone = var.availability_zone
  subnet_name       = "${local.name_prefix}-public-subnet"
  environment       = var.environment
  is_public         = true
}

module "private_subnet" {
  source            = "../../modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.private_subnet_cidr
  availability_zone = var.availability_zone
  subnet_name       = "${local.name_prefix}-private-subnet"
  environment       = var.environment
  is_public         = false
}

# Internet Gateway
module "igw" {
  source      = "../../modules/igw"
  vpc_id      = module.vpc.vpc_id
  igw_name    = "${local.name_prefix}-igw"
  environment = var.environment
}

# Route tables
module "public_route_table" {
  source           = "../../modules/route-table"
  vpc_id           = module.vpc.vpc_id
  subnet_id        = module.public_subnet.subnet_id
  route_table_name = "${local.name_prefix}-public-rt"
  environment      = var.environment
  is_public        = true
  igw_id           = module.igw.igw_id
}

module "private_route_table" {
  source           = "../../modules/route-table"
  vpc_id           = module.vpc.vpc_id
  subnet_id        = module.private_subnet.subnet_id
  route_table_name = "${local.name_prefix}-private-rt"
  environment      = var.environment
  is_public        = false
}

# Security Group
module "security_group" {
  source      = "../../modules/security-group"
  vpc_id      = module.vpc.vpc_id
  sg_name     = "${local.name_prefix}-sg"
  environment = var.environment
}

# Public EC2
module "public_ec2" {
  source            = "../../modules/ec2"
  subnet_id         = module.public_subnet.subnet_id
  security_group_id = module.security_group.security_group_id
  instance_name     = "${local.name_prefix}-public-ec2"
  environment       = var.environment
  instance_type     = var.instance_type
  is_public         = true
}

# Private EC2
module "private_ec2" {
  source            = "../../modules/ec2"
  subnet_id         = module.private_subnet.subnet_id
  security_group_id = module.security_group.security_group_id
  instance_name     = "${local.name_prefix}-private-ec2"
  environment       = var.environment
  instance_type     = var.instance_type
  is_public         = false
}

resource "aws_subnet" "main" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = var.is_public

  tags = {
    Name        = var.subnet_name
    Environment = var.environment
    Type        = var.is_public ? "Public" : "Private"
    ManagedBy   = "Terraform"
  }
}

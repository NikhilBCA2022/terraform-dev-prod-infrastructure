resource "aws_route_table" "main" {
  vpc_id = var.vpc_id

  tags = {
    Name        = var.route_table_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_route" "internet" {
  count                  = var.is_public ? 1 : 0
  route_table_id         = aws_route_table.main.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.igw_id
}

resource "aws_route_table_association" "main" {
  subnet_id      = var.subnet_id
  route_table_id = aws_route_table.main.id
}

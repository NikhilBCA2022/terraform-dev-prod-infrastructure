resource "aws_security_group" "main" {
  name        = var.sg_name
  description = "Security group for ${var.environment}"
  vpc_id      = var.vpc_id

  # No inbound access is opened by default.
  # All outbound traffic is allowed for this learning lab.
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = var.sg_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

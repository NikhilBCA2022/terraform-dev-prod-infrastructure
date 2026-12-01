variable "vpc_id" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "is_public" {
  type    = bool
  default = false
}

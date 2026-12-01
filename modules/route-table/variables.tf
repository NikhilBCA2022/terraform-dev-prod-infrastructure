variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "route_table_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "is_public" {
  type    = bool
  default = false
}

variable "igw_id" {
  type    = string
  default = null
}

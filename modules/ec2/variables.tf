variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "is_public" {
  type    = bool
  default = false
}

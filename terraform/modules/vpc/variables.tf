variable "name" {
  type        = string
  description = "Name prefix for network resources."
}

variable "vpc_cidr" {
  type        = string
  description = "IPv4 CIDR for the VPC."
}

variable "public_subnet_cidr" {
  type        = string
  description = "IPv4 CIDR for the public subnet."
}

variable "private_subnet_cidr" {
  type        = string
  description = "IPv4 CIDR for the private subnet."
}

variable "availability_zone" {
  type        = string
  description = "Availability zone for subnets."
}

variable "tags" {
  type        = map(string)
  description = "Additional resource tags."
  default     = {}
}


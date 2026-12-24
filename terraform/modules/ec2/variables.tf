variable "name" {
  type        = string
  description = "Name prefix for the instance and security group."
}

variable "ami_id" {
  type        = string
  description = "AMI ID to launch."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for the instance."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the security group."
}

variable "key_name" {
  type        = string
  description = "Optional EC2 key pair name."
  default     = null
  nullable    = true
}

variable "enable_ssh" {
  type        = bool
  description = "Whether to permit SSH ingress."
  default     = false
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Trusted source IPv4 CIDR for SSH ingress."
  default     = null
  nullable    = true
}

variable "assign_public_ip" {
  type        = bool
  description = "Whether to assign a public IPv4 address."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Additional resource tags."
  default     = {}
}


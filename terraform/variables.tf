variable "aws_region" {
  description = "AWS region for the infrastructure."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short project name used in resource names and tags."
  type        = string
  default     = "platform-demo"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC."
  type        = string
  default     = "10.40.0.0/16"
}

variable "public_subnet_cidr" {
  description = "IPv4 CIDR for the public subnet."
  type        = string
  default     = "10.40.1.0/24"
}

variable "private_subnet_cidr" {
  description = "IPv4 CIDR for the private subnet."
  type        = string
  default     = "10.40.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for both example subnets."
  type        = string
  default     = "us-east-1a"
}

variable "ami_id" {
  description = "Current Amazon Linux 2023 AMI ID for aws_region."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the example host."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Optional existing EC2 key pair name. Required only when SSH is enabled."
  type        = string
  default     = null
  nullable    = true
}

variable "enable_ssh" {
  description = "Whether to add an SSH ingress rule to the instance security group. Prefer SSM."
  type        = bool
  default     = false
}

variable "allowed_ssh_cidr" {
  description = "Single trusted public IPv4 CIDR allowed to SSH when enable_ssh is true."
  type        = string
  default     = null
  nullable    = true
}

variable "assign_public_ip" {
  description = "Assign a public IPv4 address to the example EC2 instance."
  type        = bool
  default     = true
}


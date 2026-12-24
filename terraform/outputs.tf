output "vpc_id" {
  description = "ID of the provisioned VPC."
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the private subnet."
  value       = module.network.private_subnet_id
}

output "instance_id" {
  description = "ID of the example EC2 instance."
  value       = module.instance.instance_id
}

output "instance_public_ip" {
  description = "Public IP of the instance, if one was assigned."
  value       = module.instance.public_ip
}


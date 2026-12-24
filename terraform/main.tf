locals {
  common_tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
} 

module "network" {
  source = "./modules/vpc"

  name                 = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  availability_zone    = var.availability_zone
  tags                 = local.common_tags
}

module "instance" {
  source = "./modules/ec2"

  name               = "${var.project_name}-web"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.network.public_subnet_id
  vpc_id             = module.network.vpc_id
  key_name           = var.enable_ssh ? var.key_name : null
  enable_ssh         = var.enable_ssh
  allowed_ssh_cidr   = var.allowed_ssh_cidr
  assign_public_ip   = var.assign_public_ip
  tags               = local.common_tags

  lifecycle {
    precondition {
      condition     = !var.enable_ssh || (var.key_name != null && var.allowed_ssh_cidr != null)
      error_message = "When enable_ssh is true, set both key_name and allowed_ssh_cidr."
    }
  }
}


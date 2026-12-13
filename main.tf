locals {
  name_prefix = "${var.project}-${var.environment}-notifications"

  common_tags = merge(
    var.common_tags,
    {
      Project     = var.project
      Environment = var.environment
      Service     = "notifications"
      ManagedBy   = "terraform"
    }
  )
}

module "foundation" {
  source = "./modules/foundation"

  expected_account_id = var.expected_account_id
}

module "network" {
  source = "./modules/network"

  vpc_cidr    = var.vpc_cidr
  name_prefix = local.name_prefix
  common_tags = local.common_tags
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id          = module.network.vpc_id
  private_subnets = var.private_subnets
  common_tags     = local.common_tags
}

module "security_group" {
  source = "./modules/security_group"

  vpc_id        = module.network.vpc_id
  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules
  common_tags   = local.common_tags
}

module "launch_template" {
  source = "./modules/launch_template"

  ami_id             = var.ami_id
  instance_type      = var.instance_type
  security_group_ids = [module.security_group.security_group_id]
  common_tags        = local.common_tags
}

module "autoscaling_group" {
  source = "./modules/autoscaling_group"

  capacity                = var.capacity
  private_subnet_ids      = module.subnets.private_subnet_ids
  launch_template_id      = module.launch_template.launch_template_id
  launch_template_version = module.launch_template.latest_version
  common_tags             = local.common_tags
}

module "autoscaling_policy" {
  source = "./modules/autoscaling_policy"

  autoscaling_group_name = module.autoscaling_group.autoscaling_group_name
  target_cpu_utilization = var.target_cpu_utilization
}
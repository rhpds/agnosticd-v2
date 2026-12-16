locals {
  account_role_prefix  = "${var.cluster_name}-account"
  operator_role_prefix = "${var.cluster_name}-operator"
  replicas             = var.replicas != null ? var.replicas : var.availability_zones_count
}

module "vpc" {
  source  = "terraform-redhat/rosa-hcp/rhcs//modules/vpc"
  version = "1.7.7"

  name_prefix                       = var.cluster_name
  availability_zones_count          = var.availability_zones_count
  vpc_cidr                          = var.vpc_cidr
  tags                              = var.tags
  cleanup_rosa_vpce_security_groups = true
}

module "hcp" {
  source  = "terraform-redhat/rosa-hcp/rhcs"
  version = "1.7.7"

  cluster_name                            = var.cluster_name
  openshift_version                       = var.openshift_version
  version_channel_group                   = var.version_channel_group
  machine_cidr                            = module.vpc.cidr_block
  aws_subnet_ids                          = concat(module.vpc.public_subnets, module.vpc.private_subnets)
  aws_availability_zones                  = module.vpc.availability_zones
  replicas                                = local.replicas
  compute_machine_type                    = var.compute_machine_type
  worker_disk_size                        = var.worker_disk_size
  service_cidr                            = var.service_cidr
  pod_cidr                                = var.pod_cidr
  host_prefix                             = var.host_prefix
  aws_billing_account_id                  = var.aws_billing_account_id
  tags                                    = var.tags
  create_account_roles                    = true
  account_role_prefix                     = local.account_role_prefix
  create_oidc                             = true
  managed_oidc                            = true
  create_operator_roles                   = true
  operator_role_prefix                    = local.operator_role_prefix
  admin_credentials_username              = var.admin_credentials_username
  admin_credentials_password              = var.admin_credentials_password
  wait_for_create_complete                = true
  max_hcp_cluster_wait_timeout_in_minutes = 120
  max_machinepool_wait_timeout_in_minutes = 120
}

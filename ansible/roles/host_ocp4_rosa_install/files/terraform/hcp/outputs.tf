output "cluster_id" {
  value = module.hcp.cluster_id
}

output "cluster_api_url" {
  value = module.hcp.cluster_api_url
}

output "cluster_console_url" {
  value = module.hcp.cluster_console_url
}

output "account_role_prefix" {
  value = local.account_role_prefix
}

output "operator_role_prefix" {
  value = local.operator_role_prefix
}

output "cluster_admin_username" {
  value     = module.hcp.cluster_admin_username
  sensitive = true
}

output "cluster_admin_password" {
  value     = module.hcp.cluster_admin_password
  sensitive = true
}

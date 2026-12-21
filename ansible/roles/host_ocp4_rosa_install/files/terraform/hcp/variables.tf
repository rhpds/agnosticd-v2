variable "cluster_name" {
  type        = string
  description = "ROSA cluster name. Account and operator role prefixes are derived from this, so each GUID owns its own roles."
}

variable "aws_region" {
  type = string
}

variable "openshift_version" {
  type        = string
  description = "Full OpenShift version, for example 5.0.3."
}

variable "version_channel_group" {
  type    = string
  default = "stable"
}

variable "availability_zones_count" {
  type    = number
  default = 3
}

variable "replicas" {
  type        = number
  default     = null
  description = "Worker replicas. When unset, one replica per availability zone."
}

variable "compute_machine_type" {
  type    = string
  default = null
}

variable "worker_disk_size" {
  type    = number
  default = null
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "service_cidr" {
  type    = string
  default = null
}

variable "pod_cidr" {
  type    = string
  default = null
}

variable "host_prefix" {
  type    = number
  default = null
}

variable "aws_billing_account_id" {
  type    = string
  default = null
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "admin_credentials_username" {
  type        = string
  default     = "cluster-admin"
  description = "Cluster admin created with the cluster. cluster-admin is the break-glass user."
}

variable "admin_credentials_password" {
  type        = string
  default     = null
  sensitive   = true
  description = "Password for the cluster admin. At least 14 ASCII characters, no spaces, with upper, lower, and a number or symbol."
}

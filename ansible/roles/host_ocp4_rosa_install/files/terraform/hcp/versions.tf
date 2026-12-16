# Module sources are pinned in main.tf to terraform-redhat/rosa-hcp/rhcs 1.7.7.
# terraform init downloads that registry module, including modules/vpc, into the
# output directory. Nothing from the upstream repository is copied into this tree.

terraform {
  required_version = ">= 1.5.7"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.51.0"
    }
    rhcs = {
      source  = "terraform-redhat/rhcs"
      version = ">= 1.7.14"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "rhcs" {}

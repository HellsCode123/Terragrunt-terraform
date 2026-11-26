# Include common root configuration

include "root" {
  path = find_in_parent_folders("root.hcl")
}

# Read environment configuration

locals {
  env = read_terragrunt_config(
    find_in_parent_folders("env.hcl")
  )
}

# Terraform module location

terraform {
  source = "../../../modules/vpc"
}

# Pass variables to Terraform module

inputs = {
  environment         = local.env.locals.environment
  vpc_cidr            = local.env.locals.vpc_cidr

  public_subnet_cidrs = local.env.locals.public_subnet_cidrs
  app_subnet_cidrs    = local.env.locals.app_subnet_cidrs
  db_subnet_cidrs     = local.env.locals.db_subnet_cidrs

  tags = local.env.locals.tags
}
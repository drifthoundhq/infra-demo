include "root" {
  path = find_in_parent_folders()
}

include "env" {
  path   = "${get_terragrunt_dir()}/../env.hcl"
  expose = true
}

include "stack" {
  path   = "${get_terragrunt_dir()}/../../../stacks/billing-platform/terragrunt.hcl"
  expose = true
}

terraform {
  source = "${get_terragrunt_dir()}/../../../modules/random-resources"
}

inputs = {
  project_name    = "proj-2296f8"
  environment     = include.env.locals.environment
  instance_name   = "instance-3ff582"
  resource_prefix = "res-711bbb"
  service_name    = "svc-494097"
}

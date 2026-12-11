output "vpc_ids" {
  description = "A map of environment name to VPC id."
  value       = { for env, net in module.network : env => net.vpc_id }
}

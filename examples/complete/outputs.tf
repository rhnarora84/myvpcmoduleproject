output "vpc_id" {
  description = "The ID of the created VPC"
  value       = module.vpc.vpc_id
  
}

output "subnet_ids" {
  description = "A map of subnet names to their IDs"
  value       = module.vpc.subnet_ids
  
}

output "az" {
    description = "A map of subnet names to their availability zones"
    value       = module.vpc.availability_zones
  
}
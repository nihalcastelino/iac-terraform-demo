output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.networking.public_subnet_ids
}

output "web_asg_name" {
  description = "Name of the web server auto-scaling group"
  value       = module.compute.asg_name
}

output "db_endpoint" {
  description = "RDS endpoint"
  value       = module.database.db_endpoint
}

output "data_bucket_arn" {
  description = "ARN of the data S3 bucket"
  value       = module.storage.data_bucket_arn
}

output "logs_bucket_arn" {
  description = "ARN of the logs S3 bucket"
  value       = module.storage.logs_bucket_arn
}

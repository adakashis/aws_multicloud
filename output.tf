# Network outputs
output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnets" {
  value = module.network.public_subnets
}

output "private_subnets" {
  value = module.network.private_subnets
}

# Security outputs
output "web_sg_id" {
  value = module.security.web_sg_id
}

output "app_sg_id" {
  value = module.security.app_sg_id
}

output "waf_arn" {
  value = module.security.waf_arn
}

# Load balancer outputs
output "alb_dns_name" {
  value = module.loadbalancer.alb_dns_name
}

output "nlb_dns_name" {
  value = module.loadbalancer.nlb_dns_name
}

# EKS outputs
output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_node_group_name" {
  value = module.eks.node_group_name
}

# Data outputs
output "redis_endpoint" {
  value = module.data.redis_endpoint
}

output "s3_bucket_name" {
  value = module.data.s3_bucket_name
}

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
    region = var.region
}

module "network" {
    source = "./module/network"
    vpc_cidr = "10.0.0.0/16"
}

module "security" {
    source = "./module/security"
    vpc_id = module.network.vpc_id
}

module "load_balancer" {
    source = "./module/load_balancer"
    vpc_id = module.network.vpc_id
   public_subents = module.network.public_subnets
   private_subnets = module.network.private_subnets
}

module "eks" {
    source = "./module/eks"
    vpc_id = module.network.vpc_id
    private_subnets = module.network.private_subnets
}

module "data" {
    source = "./module/data"
    vpc_id = module.network.vpc_id
    private_subnets = module.network.private_subnets
}

module "dns" {
    source = "./module/dns"
    alb_dns_name = module.load_balancer.alb_dns_name
}


variable "region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "us-west-1"
}

variable "vpc_cidr" { 
    description = "CIDR block for the VPC."
    type = string
    default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
    description = "List of CIDR blocks for public subnets."
    type = list(string)
    default = ["10.0.1.0/24"]
}

variable "private_subnet_cidrs" {
    description = "List of CIDR blocks for private subnets."
    type = list(string)
    default = ["10.0.2.0/24"]
}

variable "az" {
    description = "Availability zone for the resources."
    type = string
    default = "us-west-1a"
}

variable "s3_bucket_name" {
    description = "Name of the S3 bucket for data storage."
    type = string
    default = "my-app-data-bucket"
}

variable "cluster_role_arn" {
    description = "ARN of the IAM role for the EKS cluster."
    type = string
}

variable "node_role_arn" {
    description = "ARN of the IAM role for the EKS node group."
    type = string
}


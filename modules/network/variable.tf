variable "vpc_cidr" {
    type        = string
    description = "CIDR block for the VPC"
}

variable "public_subnet_cidr" {
    type = string
    description = "Comma-separated list of CIDR blocks for public subnets"
}

variable "private_subnet_cidr" {
    type = string
    description = "Comma-separated list of CIDR blocks for private subnets"
}

variable "az" {
    type     = string
    description = "Availability zone for the resources"
}
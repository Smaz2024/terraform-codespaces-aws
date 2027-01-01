# Static configuration with hardcoded values
# Retrieve the availability zones in the target region
data "aws_availability_zones" "available" {
  state = "available"
}

# Retrieve information about the target region
data "aws_region" "current" {}

# Retrieve information about the user and account
data "aws_caller_identity" "current" {}

resource "aws_vpc" "production" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "${var.environment}-vpc"
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "manual-deployment"
    Region      = data.aws_region.current.region
    AccountID   = data.aws_caller_identity.current.account_id
  }
}

resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.production.id
  cidr_block              = "10.0.1.0/24" #cidr_block              = var.subnet_cidr --> in case of error
  availability_zone       = "us-east-1a" #data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name        = "production-private-subnet"
    Environment = "production"
    Project     = "static-infrastructure"
    ManagedBy   = "terraform"
    Region      = "us-east-1"
    AZ          = "us-east-1a"
  }
}

resource "aws_route_table" "static" {
  vpc_id = aws_vpc.production.id

  tags = {
    Name        = "${var.environment}-route-table"
    Environment = "${var.environment}"
    Project     = "${var.project_name}"
    ManagedBy   = "terraform"
    Region      = "${data.aws_region.current.region}" # .name is deprecated, use .region instead
  }
}
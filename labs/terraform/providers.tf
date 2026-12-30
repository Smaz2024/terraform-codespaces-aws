terraform {
  required_version = ">= 1.17.3" # Replace with your installed version
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Environment = "learning-terraform"
      Managed_By  = "Terraform"
    }
  }
}
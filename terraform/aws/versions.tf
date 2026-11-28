terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "ap-southeast-2"
  profile = var.aws_profile

  default_tags {
    tags = {
      Project   = "OpsPulse360"
      ManagedBy = "Terraform"
    }
  }
}

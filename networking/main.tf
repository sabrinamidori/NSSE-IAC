terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "sm-nsse-terraform-state-files"
    key    = "networking/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    dynamodb_table = "sm-nsse-terraform-state-locking"
  }
}

provider "aws" {
  region = var.region
  assume_role {
    role_arn    = var.assume_role.role_arn
    external_id = var.assume_role.external_id
  }
}

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment after bootstrap apply (Day 4):
  # backend "s3" {
  #   bucket         = "hullted2-my-ai-site-test-terraform-state"
  #   key            = "production/terraform.tfstate"
  #   region         = "eu-west-2"
  #   dynamodb_table = "my-ai-site-test-terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region
}

module "static_site" {
  source = "../../modules/static-site"

  project_name  = var.project_name
  environment   = "production"
  github_repo   = var.github_repo
  github_branch = "main"
  aws_region    = var.aws_region
}

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment AFTER bootstrap apply (Part B below):
  # backend "s3" {
  #   bucket         = "hullted2-my-ai-site-test-terraform-state"
  #   key            = "staging/terraform.tfstate"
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

  project_name     = var.project_name
  environment      = "staging"
  site_bucket_name = var.site_bucket_name
  github_repo      = var.github_repo
  github_branch    = "staging"
  aws_region       = var.aws_region
}

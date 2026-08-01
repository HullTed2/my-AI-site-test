# Reusable static-site module (stub for Step 3)
# Day 2: we will fill this in with S3, CloudFront, OAC, and GitHub OIDC IAM role.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# Placeholder output until real resources are added on Day 2
output "module_ready" {
  description = "Confirms the module skeleton is wired correctly"
  value       = "static-site module stub for ${local.name_prefix}"
}

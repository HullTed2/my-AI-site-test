variable "project_name" {
  description = "Short project name used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name (staging or production)"
  type        = string
}

variable "site_bucket_name" {
  description = "Globally unique S3 bucket name for website files"
  type        = string
}

variable "github_repo" {
  description = "GitHub repo in org/name format for OIDC trust policy"
  type        = string
}

variable "github_branch" {
  description = "Git branch allowed to deploy (staging or main)"
  type        = string
}

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "eu-west-2"
}

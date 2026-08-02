variable "project_name" {
  description = "Short project name used in resource names"
  type        = string
  default     = "my-ai-site-test"
}

variable "site_bucket_name" {
  description = "Globally unique S3 bucket name for staging site files"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-2"
}

variable "github_repo" {
  description = "GitHub repo for OIDC (org/name)"
  type        = string
  default     = "HullTed2/my-AI-site-test"
}

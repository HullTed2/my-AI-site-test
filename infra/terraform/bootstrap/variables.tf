variable "project_name" {
  description = "Short project name used in tags"
  type        = string
  default     = "my-ai-site-test"
}

variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "eu-west-2"
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state"
  type        = string
}

variable "lock_table_name" {
  description = "DynamoDB table name for Terraform state locking"
  type        = string
  default     = "my-ai-site-test-terraform-locks"
}

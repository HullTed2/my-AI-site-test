output "s3_bucket_name" {
  description = "Add this to GitHub staging environment secret: S3_BUCKET"
  value       = module.static_site.s3_bucket_name
}

output "cloudfront_distribution_id" {
  description = "Add this to GitHub staging environment secret: CLOUDFRONT_DISTRIBUTION_ID"
  value       = module.static_site.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  description = "Staging site URL after you upload files"
  value       = "https://${module.static_site.cloudfront_domain_name}"
}

output "github_actions_role_arn" {
  description = "Add this to GitHub staging environment secret: AWS_ROLE_ARN"
  value       = module.static_site.github_actions_role_arn
}

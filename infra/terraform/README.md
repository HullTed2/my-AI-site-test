# Terraform layout

```
infra/terraform/
├── bootstrap/          # One-time: S3 state bucket + DynamoDB lock table
├── modules/
│   └── static-site/    # Reusable S3 + CloudFront + OIDC module
└── environments/
    ├── staging/        # Staging AWS resources
    └── production/     # Production AWS resources
```

## Order of operations

1. **Bootstrap** (once): create remote state storage
2. **Staging**: apply module for staging S3 + CloudFront
3. **Production**: apply module for production S3 + CloudFront

## Day 2 commands (staging)

```bash
cd infra/terraform/bootstrap
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply

cd ../environments/staging
terraform init
terraform plan
```

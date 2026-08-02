# Terraform layout

```
infra/terraform/
├── bootstrap/          # One-time: S3 state bucket + DynamoDB + GitHub OIDC
├── modules/
│   └── static-site/    # S3 + CloudFront + GitHub deploy IAM role
└── environments/
    ├── staging/        # Staging AWS resources
    └── production/     # Production AWS resources (Step 6)
```

## Step 4 order of operations

1. Configure AWS CLI (`aws configure`)
2. Bootstrap (once)
3. Apply staging
4. Copy Terraform outputs into GitHub `staging` environment secrets

## Commands

### Part A — Bootstrap

```bash
cd infra/terraform/bootstrap
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars if needed (bucket name must be globally unique)

terraform init
terraform plan
terraform apply
```

### Part B — Staging

After bootstrap succeeds, uncomment the `backend "s3"` block in
`environments/staging/main.tf`, then:

```bash
cd ../environments/staging
terraform init -migrate-state   # or: terraform init (if first init)
terraform plan
terraform apply
terraform output
```

Use `terraform output` values for GitHub secrets in the `staging` environment.

# IaC Terraform Demo

A demo AWS infrastructure project defined in Terraform, used for testing policy-as-code review tooling.

## Architecture

- **VPC** with public/private subnets across 2 AZs
- **EC2** web servers behind an Auto Scaling Group
- **RDS** PostgreSQL database (multi-AZ optional)
- **S3** buckets for data and logs
- **Security Groups** for network access control

## Modules

| Module | Purpose |
|--------|---------|
| `modules/networking` | VPC, subnets, internet gateway, NAT |
| `modules/compute` | EC2 instances, ASG, launch template |
| `modules/database` | RDS PostgreSQL instance |
| `modules/storage` | S3 buckets for data and logs |

## Usage

```bash
terraform init
terraform plan -var-file="environments/staging.tfvars"
terraform apply -var-file="environments/staging.tfvars"
```

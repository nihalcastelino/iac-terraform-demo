# ADR-001: Use AWS as Primary Cloud Provider

## Status
Accepted

## Context
We need to choose a cloud provider for our infrastructure. The team has the most experience with AWS and our existing CI/CD pipeline already integrates with AWS services.

## Decision
We will use AWS as our primary cloud provider. All infrastructure MUST be defined using Terraform with the following requirements:

- All data at rest MUST be encrypted (S3, RDS, EBS)
- No public access to databases
- Security groups MUST follow least-privilege principles
- All S3 buckets MUST have versioning enabled
- RDS instances MUST use multi-AZ for production
- All resources MUST be tagged with Project and Environment

## Consequences
- Team can leverage existing AWS expertise
- Lock-in to AWS ecosystem
- Must maintain Terraform state management
- Need AWS cost monitoring and optimization

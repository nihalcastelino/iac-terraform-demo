# ADR-002: PostgreSQL on RDS for Primary Database

## Status
Accepted

## Context
We need a reliable relational database for our application. Options considered:
1. Self-managed PostgreSQL on EC2
2. Amazon RDS PostgreSQL
3. Amazon Aurora PostgreSQL

## Decision
We will use Amazon RDS PostgreSQL for the following reasons:
- Managed service reduces operational burden
- Automatic backups and point-in-time recovery
- Multi-AZ for high availability
- Cost-effective for our current scale

### Security Requirements
- Storage encryption MUST be enabled using AWS KMS
- Database MUST NOT be publicly accessible
- Credentials MUST be stored in AWS Secrets Manager (not SSM Parameter Store as plaintext)
- Backup retention MUST be at least 7 days
- Deletion protection MUST be enabled for staging and production

### Performance Requirements
- Use gp3 storage for cost-performance balance
- Instance size should match actual workload (start with db.t3.medium for staging)
- Enable Performance Insights for monitoring

## Consequences
- Depends on AWS RDS service availability
- Limited PostgreSQL extension support vs self-managed
- Automatic minor version upgrades simplify maintenance
- Must plan for major version upgrades

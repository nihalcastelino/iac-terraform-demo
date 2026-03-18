---
meta:
  version: "2.0"
  enforcement_level: "BLOCK"
---

# Infrastructure as Code Policy

## Security

### No Hardcoded Credentials
- **Rule**: MUST NOT contain hardcoded passwords, API keys, or secrets in Terraform files
- **Severity**: critical
- **Enforcement**: BLOCK

### Encryption at Rest
- **Rule**: All data stores (RDS, S3, EBS) MUST have encryption enabled
- **Severity**: high
- **Enforcement**: BLOCK

### No Public Database Access
- **Rule**: Database instances MUST NOT be publicly accessible
- **Severity**: critical
- **Enforcement**: BLOCK

### Security Group Least Privilege
- **Rule**: Security groups MUST NOT allow unrestricted ingress (0.0.0.0/0 on all ports)
- **Severity**: high
- **Enforcement**: WARN

### S3 Bucket Security
- **Rule**: S3 buckets MUST NOT use public-read ACL
- **Severity**: high
- **Enforcement**: BLOCK

### S3 Versioning
- **Rule**: S3 buckets storing application data MUST have versioning enabled
- **Severity**: medium
- **Enforcement**: WARN

## Reliability

### Multi-AZ for Production
- **Rule**: Production databases MUST use multi-AZ deployment
- **Severity**: medium
- **Enforcement**: WARN

### Auto Scaling
- **Rule**: Compute workloads SHOULD use auto-scaling groups with min capacity >= 2
- **Severity**: medium
- **Enforcement**: WARN

## Cost Optimization

### Right-Sizing
- **Rule**: Instance types SHOULD be appropriate for workload (avoid oversized instances for simple web servers)
- **Severity**: medium
- **Enforcement**: WARN

### Tagging
- **Rule**: All resources MUST have Environment and Project tags
- **Severity**: low
- **Enforcement**: WARN

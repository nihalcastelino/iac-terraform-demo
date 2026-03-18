# ADR-003: Network Security Architecture

## Status
Accepted

## Context
We need a clear network security strategy that balances accessibility with protection of sensitive resources.

## Decision

### VPC Design
- Single VPC per environment (dev, staging, production)
- Public subnets for load balancers and NAT gateways only
- Private subnets for application servers and databases
- Minimum 2 availability zones for redundancy

### Security Groups
- MUST follow least-privilege principle
- No security group should allow 0.0.0.0/0 on all ports
- Web-facing resources: allow only ports 80 and 443
- Database resources: allow only the application security group as source
- SSH/RDP access: only through bastion host with IP whitelist

### Data Protection
- All inter-service communication within the VPC
- TLS required for all external-facing endpoints
- VPC Flow Logs enabled for audit trail

## Consequences
- More complex network setup
- NAT gateway costs for private subnet internet access
- Bastion host required for direct database access
- Flow logs increase CloudWatch costs

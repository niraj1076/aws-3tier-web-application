# Architecture Notes

This project implements a secure AWS 3-Tier architecture.

Layers:
1. Web Layer – Public Subnets
2. Application Layer – Private Subnets
3. Database Layer – Private Subnets

Traffic Flow:
User → Internet ALB → Web ASG → Internal ALB → App ASG → RDS

Key Design Decisions:
- Custom VPC for isolation
- Multi-AZ deployment for high availability
- No public access to App or Database
- Security Group based tier-to-tier access

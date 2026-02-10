
# AWS 3-Tier Web Application Architecture

## Project Overview

This project demonstrates the design and implementation of a **secure, highly available, and scalable 3-tier web application** on AWS using managed services.

The architecture follows **AWS best practices** by isolating each layer using a **custom VPC, public and private subnets, security groups, Auto Scaling Groups, and Application Load Balancers**.

The infrastructure was created using a **bottom-to-top deployment approach**:

1. Database Layer  
2. Application Layer  
3. Web Layer  

This ensures all dependent services (DNS endpoints and load balancers) are available during configuration.

---

## AWS Region

- **ap-south-1 (Mumbai)**

---

## Architecture Components

- Custom VPC  
- Internet Gateway (IGW)  
- Public and Private Subnets  
- Route Tables  
- Application Load Balancers (Internet-facing & Internal)  
- Auto Scaling Groups  
- EC2 Launch Templates  
- Amazon RDS (MySQL)  
- Security Groups  
- CloudWatch (default monitoring)

---

## Architecture Diagram

The following diagram represents the complete **AWS 3-Tier Web Application Architecture** implemented in this project.

![AWS 3-Tier Architecture](architecture/aws-3tier-architecture.png)

### Architecture Overview

- Users access the application via an **Internet-facing Application Load Balancer**
- Traffic is routed to the **Web Layer Auto Scaling Group** in public subnets
- Web servers forward requests to the **Internal Application Load Balancer**
- Internal ALB distributes traffic to the **Application Layer Auto Scaling Group** in private subnets
- Application servers securely communicate with **Amazon RDS (MySQL)** in private subnets
- Security Groups enforce **strict tier-to-tier access**
- Multi-AZ deployment ensures **high availability and fault tolerance**

---

## Step-by-Step Implementation

---

## Step 1: Create Custom VPC

- Created a **custom VPC** with a dedicated CIDR block
- Enabled:
  - DNS Resolution
  - DNS Hostnames

**Why this is important:**
- Provides complete network isolation
- Enables internal DNS-based communication between ALBs, EC2, and RDS

---

## Step 2: Availability Zone Design

- Resources are distributed across **multiple Availability Zones** in `ap-south-1`
- Public subnets are created in different AZs for the Web Layer
- Private subnets are created in different AZs for:
  - Application Layer Auto Scaling Group
  - Database Layer (RDS)

**Benefit:**
- Application remains available even if one AZ fails
- Improves fault tolerance and resilience

---

## Step 3: Create Subnets

### Public Subnets

- Created **2 public subnets**
- Enabled **Auto-assign Public IPv4**
- Used for:
  - Internet-facing Application Load Balancer
  - Web Layer Auto Scaling Group

### Private Subnets

- Created **4 private subnets**
- Used for:
  - Application Layer Auto Scaling Group (2 subnets)
  - Amazon RDS (2 subnets)

**Security Benefit:**
- Only the Web Layer is exposed to the internet
- Application and Database layers remain isolated

---

## Step 4: Internet Gateway & Route Tables

### Internet Gateway (IGW)

- Created an Internet Gateway
- Attached it to the custom VPC

### Public Route Table

- Added route:
  - `0.0.0.0/0 → Internet Gateway`
- Associated with public subnets

### Private Route Table

- Contains only **local VPC routing**
- No internet route added
- Associated with all private subnets

**Outcome:**
- Internet access limited to public subnets
- Private subnets have no direct internet exposure

---

## Step 5: Create Security Groups

### Web Layer Security Group

- Inbound:
  - HTTP (80) from Internet-facing ALB
- Outbound:
  - Allowed to Application Layer ALB

### Application Layer Security Group

- Inbound:
  - Application port from Web Layer ALB only
- Outbound:
  - Allowed to Database Layer

### Database Security Group

- Inbound:
  - MySQL (3306) from Application Security Group only
- Public access disabled

**Security Principle Applied:**
- Least privilege
- Tier-to-tier communication only

---

## Step 6: Create Database Layer (Amazon RDS)

- Created **Amazon RDS (MySQL)**
- Configured:
  - Subnet group using private subnets
  - Public accessibility: **Disabled**
  - Database Security Group
- Enabled Multi-AZ (if applicable)
- Captured the **RDS endpoint (DNS name)**

**Why created first:**
- Application servers require DB endpoint during configuration

---

## Step 7: Create Application Layer Launch Template

- Created EC2 Launch Template for application servers
- Included:
  - AMI and instance type
  - Application Layer Security Group
  - User data script to install dependencies and configure DB connection
- No public IP assigned

---

## Step 8: Create Target Groups & Health Checks

### Application Layer Target Group

- Protocol: HTTP
- Port: Application-specific
- Health check configured on application endpoint
- Associated with **Internal Application Load Balancer**

### Web Layer Target Group

- Protocol: HTTP
- Port: 80
- Health check path: `/`
- Associated with **Internet-facing Application Load Balancer**

**Purpose:**
- Continuous health monitoring
- Automatic detection of unhealthy instances

---

## Step 9: Create Internal Load Balancer (Application Layer)

- Created **Internal Application Load Balancer**
- Deployed in private subnets
- Attached to Application Layer target group

**Purpose:**
- Secure internal traffic routing
- Load balancing across application servers

---

## Step 10: Create Application Layer Auto Scaling Group

- Created Auto Scaling Group using Application Launch Template
- Placed in **2 private subnets**
- Attached to internal ALB target group
- Desired, minimum, and maximum capacity configured

---

## Step 11: Auto Scaling Health Check Configuration

- Health check type: **Application Load Balancer**
- Health check grace period configured to allow application warm-up
- If an instance fails health checks:
  - Instance is terminated
  - New instance is launched automatically

**Result:**
- Self-healing application layer
- Improved reliability and uptime

---

## Step 12: Create Web Layer Launch Template

- Created Launch Template for Web Layer
- Installed and configured **Nginx**
- Configured Nginx as reverse proxy
- Used **Application ALB DNS name** in configuration

---

## Step 13: Create Internet-Facing Load Balancer (Web Layer)

- Created **Internet-facing Application Load Balancer**
- Deployed in public subnets
- HTTP listener configured
- Attached to Web Layer target group

---

## Step 14: Create Web Layer Auto Scaling Group

- Created Auto Scaling Group using Web Launch Template
- Placed in public subnets
- Attached to Internet-facing ALB
- Health checks enabled

---

## Traffic Flow

```

User
↓
Internet-facing ALB
↓
Web Auto Scaling Group
↓
Internal Application ALB
↓
Application Auto Scaling Group
↓
Amazon RDS (Private Subnets)

```

---

## High Availability & Security

- Multi-AZ deployment across all layers
- Auto Scaling for fault tolerance
- Private subnets for Application and Database layers
- Security Group–based tier isolation
- No public access to Application and Database layers

---

## AWS Services Used

- Amazon VPC
- EC2
- Auto Scaling
- Application Load Balancer
- Amazon RDS
- IAM
- Security Groups
- Route Tables
- CloudWatch (default metrics)

---

## Project Status

✅ Completed  
🚀 Production-ready 3-Tier Architecture  
📌 Ready for Terraform, CI/CD, and Monitoring Enhancements

---

## Future Enhancements

- Infrastructure as Code using Terraform
- HTTPS using ACM
- CloudWatch alarms and dashboards
- Auto-remediation using EventBridge + Lambda
- CI/CD pipeline integration

---

### Interview Note

This project demonstrates:
- Real-world cloud architecture
- Security-first design
- High availability
- Scalability and self-healing concepts
```

---

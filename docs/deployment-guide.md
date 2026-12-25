# Deployment Guide

## 1. Network Setup
- Create VPC: ha-vpc
- Configure public and private subnets
- Attach Internet Gateway
- Create NAT Gateway

## 2. Routing
- Public route table -> Internet Gateway
- Private route table -> NAT Gateway

## 3. Security
- ALB SG: Allow HTTP 80 from anywhere
- EC2 SG: Allow HTTP 80 from ALB SG only

## 4. Compute
- Create EC2 Launch Template
- Select Amazon Linux 2023
- Configure User Data
- Use t3.micro

## 5. Load Balancing
- Create Target Group
- Configure HTTP health checks
- Create Internet-facing ALB

## 6. Auto Scaling
- Create Auto Scaling Group
- Attach Target Group
- Minimum: 2
- Desired: 2
- Maximum: 4

## 7. Validation
- Open ALB DNS
- Verify application response
- Check target health
- Terminate one EC2 instance
- Verify automatic replacement

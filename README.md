# Highly Available Web Application using AWS

## Project Overview

Designed and deployed a highly available web application infrastructure using AWS EC2, Application Load Balancer (ALB), and Auto Scaling Group (ASG).

The application runs on EC2 instances distributed across two Availability Zones. The Application Load Balancer distributes incoming HTTP traffic, while the Auto Scaling Group maintains application capacity and replaces unhealthy instances.

## Architecture

![AWS Architecture](architecture/architecture.png)

## AWS Services Used

- **Amazon VPC:** Custom network with CIDR `10.0.0.0/16`.
- **Public Subnets:** Two subnets hosting the internet-facing Application Load Balancer.
- **Private Subnets:** Two subnets hosting EC2 instances.
- **Internet Gateway:** Provides internet connectivity to public resources.
- **NAT Gateway:** Allows outbound internet connectivity from private subnets.
- **Route Tables:** Control traffic routing between networks.
- **Security Groups:** Restrict HTTP traffic between ALB and EC2.
- **Amazon EC2:** Hosts the Apache web server.
- **Launch Template:** Automates EC2 instance configuration using User Data.
- **Application Load Balancer:** Distributes HTTP traffic across healthy instances.
- **Auto Scaling Group:** Maintains instance capacity and replaces unhealthy instances.
- **Target Group:** Performs health checks on backend instances.

## Network Configuration

| Resource | Configuration |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private Subnet 1 | 10.0.3.0/24 |
| Private Subnet 2 | 10.0.4.0/24 |
| Availability Zones | 2 |

## Application Configuration

Apache HTTP Server is installed automatically using EC2 User Data.

The application displays:
- Application health status
- EC2 hostname
- EC2 instance ID

See `scripts/user-data.sh`.

## Auto Scaling Configuration

| Parameter | Value |
|---|---:|
| Minimum capacity | 2 |
| Desired capacity | 2 |
| Maximum capacity | 4 |
| Scaling policy | CPU Target Tracking |
| CPU target | 50% |

## Security Configuration

- ALB accepts HTTP traffic on port 80.
- EC2 accepts HTTP traffic only from the ALB Security Group.
- EC2 instances run in private subnets.
- NAT Gateway provides outbound internet access to private instances.

## Deployment Workflow

1. Created a custom VPC.
2. Created two public and two private subnets.
3. Attached an Internet Gateway.
4. Configured a NAT Gateway.
5. Created public and private route tables.
6. Configured Security Groups.
7. Created an EC2 Launch Template.
8. Installed Apache using User Data.
9. Created an Application Load Balancer.
10. Configured the Target Group and health checks.
11. Created an Auto Scaling Group.
12. Tested load balancing and instance replacement.

## Testing and Validation

- Verified application accessibility through ALB DNS.
- Verified EC2 target health checks.
- Tested traffic distribution across instances.
- Terminated an EC2 instance to test automatic replacement.
- Tested Auto Scaling by increasing desired capacity.

## Project Structure

```text
highly-available-web-app/
├── README.md
├── architecture/
├── screenshots/
├── scripts/
│   └── user-data.sh
└── docs/
    └── deployment-guide.md
```

## Learning Outcomes

- AWS networking and VPC architecture.
- Public and private subnet configuration.
- Application Load Balancing.
- EC2 Auto Scaling.
- Launch Template automation.
- Security Group configuration.
- High availability and fault tolerance.

## Author

Piyush Sontakke

GitHub: https://github.com/Piyush200405/

---

**Note:** This project was deployed using the AWS Management Console. The architecture and configurations are documented for learning and demonstration purposes.

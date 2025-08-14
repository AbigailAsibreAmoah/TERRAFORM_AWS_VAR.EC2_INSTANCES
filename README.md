# AWS Variable EC2 Deployment with Terraform

## Project Overview

This project demonstrates basic AWS infrastructure deployment using Terraform. This documentation follows my learning journey with Infrastructure as Code (IaC) as I transition from HR to Cloud Engineering.

## What This Creates

- 3 EC2 instances running in AWS
- Region: US East 1 (Northern Virginia)
- Instance Type: t3.micro (1 vCPU, 1GB RAM)
- Estimated Cost: Approximately $10/month for all 3 instances

## Architecture

```
AWS Cloud (us-east-1)
│
├── EC2 Instance: Abigail_Instance_1
├── EC2 Instance: Abigail_Instance_2
└── EC2 Instance: Abigail_Instance_3
```

## Project Structure

```
.
├── main.tf          # Main Terraform configuration
├── README.md        # This file
└── .gitignore       # Ignore Terraform state files
```

## Prerequisites

Before running this project, ensure you have:

### 1. AWS CLI installed and configured
```bash
aws configure
# Enter your AWS Access Key ID, Secret Access Key, and default region
```

### 2. Terraform installed
- Download from terraform.io
- Verify installation: `terraform --version`

### 3. AWS Account with appropriate permissions
- EC2 full access (for learning purposes)
- In production environments, use least-privilege access

## Configuration Files

### Provider Configuration
```hcl
provider "aws" {
  region  = "us-east-1"
  profile = "default"
}
```

**Explanation:**
- **Region**: Where your resources will be created (us-east-1 = Northern Virginia)
- **Profile**: Which AWS credentials to use from your ~/.aws/credentials file

### EC2 Instances
```hcl
resource "aws_instance" "My_app_server" {
  ami           = "ami-0de716d6197524dd9"
  instance_type = "t3.micro"
  count         = 3

  tags = { 
    Name = "Abigail_Instance_${count.index + 1}"
  }
}
```

**Component Breakdown:**
- **ami**: Amazon Machine Image ID (Ubuntu Server in this case)
- **instance_type**: Server size (t3.micro = smallest, perfect for learning)
- **count**: Creates 3 identical instances
- **tags**: Labels for organization (creates Instance_1, Instance_2, Instance_3)

## Deployment Instructions

### Step 1: Clone and Navigate
```bash
git clone <your-repo-url>
cd <your-project-folder>
```

### Step 2: Initialize Terraform
```bash
terraform init
```
This downloads the AWS provider and sets up your working directory.

### Step 3: Plan Your Deployment
```bash
terraform plan
```
This shows you what Terraform will create without actually creating it.

### Step 4: Deploy Infrastructure
```bash
terraform apply
```
Type `yes` when prompted to confirm the deployment.

### Step 5: Verify Deployment
- Navigate to AWS Console > EC2 > Instances
- You should see 3 instances named "Abigail_Instance_1", "Abigail_Instance_2", "Abigail_Instance_3"

## Essential Commands

| Command | Purpose |
|---------|---------|
| `terraform init` | Initialize working directory |
| `terraform plan` | Preview changes before applying |
| `terraform apply` | Deploy infrastructure |
| `terraform destroy` | Delete all resources |
| `terraform state list` | Show managed resources |
| `terraform output` | Display output values |

## Cost Management

**Estimated Monthly Cost**: Approximately $23 USD for 3 t3.micro instances

**Cost Breakdown per instance:**
- t3.micro: $0.0104/hour
- Monthly (730 hours): approximately $7.59
- **Total for 3 instances**: approximately $22.77/month

**Important**: Remember to run `terraform destroy` when finished learning to avoid ongoing charges.

## Security Considerations

**Current Setup**: Basic learning environment
- Uses default security groups
- No SSH key pairs specified (cannot SSH into instances)
- Uses default VPC

**Production Requirements**: Would include:
- Custom security groups with specific port access rules
- SSH key pairs for secure access
- Custom VPC with private and public subnets
- Proper IAM roles and policies

## Common Issues and Solutions

### Issue: "Error: InvalidAMI.NotFound"
**Solution**: AMI IDs are region-specific. Update the AMI ID to match your chosen region.

### Issue: "Error: UnauthorizedOperation"
**Solution**: Verify your AWS credentials and check IAM permissions.

### Issue: Duplicate key error in tags
**Problematic Code:**
```hcl
tags = { 
  Name = "Abigail_Instance"
  Name = "Abigail_Instance_${count.index + 1}"  # This creates a duplicate key error
}
```
**Solution**: Remove the duplicate key, keep only the dynamic naming:
```hcl
tags = { 
  Name = "Abigail_Instance_${count.index + 1}"
}
```

## Learning Resources

Resources that helped during my career transition:

- Terraform AWS Provider Documentation
- AWS Free Tier (perfect for learning without major costs)
- Terraform Learn (official tutorials from HashiCorp)
- AWS Well-Architected Framework

## Next Learning Steps

After mastering this basic setup, planned additions include:
- Custom VPC and subnet configuration
- Security groups with specific rules
- Application Load Balancer setup
- Auto Scaling Groups implementation
- RDS database integration
- CloudWatch monitoring and alerting

## Project Context

This is a learning project documenting my transition from HR and Administration to Cloud Engineering. The documentation style reflects beginner-friendly explanations that I found helpful during my learning process.

**Background**: Career switcher from HR/Admin to Cloud Engineering  
**Experience Level**: Beginner  
**Last Updated**: August 2025

## Important Reminder

Always run `terraform destroy` when finished experimenting to prevent unexpected AWS charges. Cloud resources continue billing until explicitly terminated.

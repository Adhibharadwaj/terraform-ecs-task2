<!-- Task 2 – Terraform ECS Fargate Infrastructure
_____________________________________________________________________________________________________________

This repository contains Terraform code to provision a production-ready AWS infrastructure that hosts a containerized application using Amazon ECS Fargate, deployed behind an Application Load Balancer (ALB).
This setup follows industry best practices around networking, security, and IaC structure.

-------------------------------------------------------------------------------------------------------------

Architecture Overview

The Terraform configuration deploys the following AWS resources:

🔹 Networking (VPC)
1 VPC (CIDR: 10.0.0.0/16)
2 Public Subnets
2 Private Subnets
Internet Gateway (for public subnets)
NAT Gateway (for outbound internet access from private subnets)
Public + Private Route Tables

🔹 Compute (ECS Fargate)
ECS Cluster
ECS Task Definition running container (default: nginx:alpine)
ECS Service (default desired count = 2)
Tasks run only in private subnets
CloudWatch Log Group for container logs

🔹 Load Balancing
Application Load Balancer (public)
ALB Listener on HTTP (80)
Target Group → forwards traffic to ECS tasks

🔹 Security
ALB Security Group (allow inbound HTTP from 0.0.0.0/0)
ECS Task Security Group (allow inbound only from ALB SG)
IAM Task Execution Role with AmazonECSTaskExecutionRolePolicy

-------------------------------------------------------------------------------------------------------------

Repository Structure

├── app/                   
│   └── README.md
└── terraform/             
    ├── alb.tf
    ├── ecs.tf
    ├── iam.tf
    ├── main.tf
    ├── outputs.tf
    ├── providers.tf
    ├── terraform.tfvars
    ├── variables.tf
    └── vpc.tf

This follows Terraform recommended practices — grouping infrastructure into logical files.

-------------------------------------------------------------------------------------------------------------

Prerequisites

Before deploying:

1. Install Terraform
https://developer.hashicorp.com/terraform/downloads

2. Configure AWS CLI Authentication
Use one of the following methods:
Option A — AWS SSO login (most secure)

    aws sso login --profile your-profile
    export AWS_PROFILE=your-profile


Option B — AWS Access Key (not recommended for public repos)

    aws configure

3. Verify Authentication

    aws sts get-caller-identity

Terraform will use whichever credentials AWS CLI is using.

-------------------------------------------------------------------------------------------------------------

How to Deploy

Run the following commands from the terraform/ directory:

    cd terraform
    terraform init
    terraform plan -out plan.tfplan
    terraform apply plan.tfplan

Terraform will provision the full stack.

-------------------------------------------------------------------------------------------------------------

Accessing the Application

After terraform apply, Terraform will output:

    alb_dns_name = <value>

Open the ALB DNS name in your browser to access the running containerized app.

-------------------------------------------------------------------------------------------------------------

Cleanup

To destroy all provisioned resources:
    terraform destroy

-------------------------------------------------------------------------------------------------------------

Security Notes

This repository does NOT include:

AWS credentials
Terraform state files
Sensitive values
Provider lock files

Ensure you do NOT commit any of the following:

    .terraform/
    terraform.tfstate
    terraform.tfstate.backup
    *.tfplan
    .terraform.lock.hcl

These are already ignored in .gitignore.

-------------------------------------------------------------------------------------------------------------
                                        Document Ends -->
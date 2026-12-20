# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Objective

Provision AWS infrastructure using Terraform and automate infrastructure deployment through GitHub Actions.

## Architecture

GitHub → GitHub Actions → Terraform → AWS Infrastructure → EC2 Nginx Web Server

## AWS Resources

- Amazon VPC
- Two Public Subnets
- Internet Gateway
- Public Route Table and Associations
- Web Security Group
- EC2 Instance
- Elastic IP
- Amazon S3 Bucket
- IAM Role
- IAM Instance Profile

## Terraform Modules

### Networking Module
Creates VPC, public subnets, Internet Gateway, route table, route associations and security group.

### Compute Module
Creates IAM Role, Instance Profile, EC2 instance and Elastic IP.

## Terraform Features

- Input Variables
- Terraform Outputs
- Reusable Modules
- S3 Remote Backend
- State Locking
- S3 Versioning
- S3 Server-Side Encryption
- S3 Public Access Protection
- EC2 User Data for Nginx installation

## Deployment Steps

1. Configure AWS provider.
2. Initialize Terraform.
3. Validate Terraform configuration.
4. Review Terraform execution plan.
5. Apply infrastructure configuration.
6. Verify AWS resources.
7. Access the web application using the Elastic IP.

## Application

The EC2 instance installs and starts Nginx using User Data.

Application URL will be available through the Elastic IP after successful deployment.

## GitHub Actions

The planned CI/CD workflow includes:

1. Checkout
2. Terraform Format
3. Terraform Init
4. Terraform Validate
5. Terraform Plan
6. Upload Plan Artifact
7. Manual Approval
8. Terraform Apply
9. Terraform Outputs
10. Infrastructure Validation

## Project Status

Terraform configuration and GitHub initial commit completed.

AWS infrastructure deployment and GitHub Actions automation are pending.

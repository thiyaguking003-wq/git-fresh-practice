# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Objective

Automate AWS infrastructure provisioning using Terraform and GitHub Actions with secure AWS OIDC authentication.

## Architecture

GitHub Repository → GitHub Actions → Terraform → AWS Infrastructure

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

- Input Variables and Outputs
- Reusable Terraform Modules
- S3 Remote Backend
- Native S3 State Locking
- S3 Versioning
- S3 Server-Side Encryption
- S3 Public Access Protection
- EC2 User Data for Nginx Installation

## GitHub Actions CI/CD

1. Checkout Repository
2. Configure AWS Credentials using OIDC
3. Setup Terraform
4. Terraform Format
5. Terraform Init
6. Terraform Validate
7. Terraform Plan
8. Upload Terraform Plan Artifact
9. Optional Terraform Apply using workflow_dispatch

## Security

- GitHub Actions OIDC authentication
- IAM Role with custom permissions
- Repository and branch restricted Trust Policy
- No AWS access keys stored in GitHub
- Terraform state stored in private S3 backend

## Deployment Status

- Terraform configuration completed.
- GitHub repository and workflow configured.
- AWS OIDC authentication verified.
- Terraform Format successful.
- Terraform Init successful.
- Terraform Validate successful.
- Terraform Plan successful.
- Plan Artifact uploaded successfully.
- Optional GitHub Actions Apply job configured; execution skipped.
- AWS infrastructure successfully deployed using Terraform CLI.
- 16 AWS resources created successfully.
- Live website validation successful (HTTP 200 OK).

## Current Infrastructure Status

Terraform Apply completed successfully.

16 AWS resources created successfully.

EC2 instance is running with Nginx web server.

VPC, Public Subnets, Internet Gateway, Route Table and Security Group verified.

S3 Bucket created with Versioning, AES256 Encryption and Public Access Block enabled.

Terraform final plan completed with no changes.

Live Application URL: http://13.206.125.229

Live website HTTP response: 200 OK.

## Application

The EC2 instance installs and starts Nginx automatically using Terraform User Data.

The application is accessible through the Elastic IP.

Live Application URL: http://13.206.125.229

HTTP response validation: 200 OK

## Project Status

Terraform infrastructure provisioning completed successfully.

GitHub repository integration and AWS OIDC authentication verified.

GitHub Actions CI/Plan workflow completed successfully.

AWS infrastructure deployed successfully using Terraform CLI.

All 16 AWS resources successfully created and Terraform state verified.

Live Nginx application tested successfully.

Terraform final plan confirmed no infrastructure changes.

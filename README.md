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
- Optional Apply job configured and verified as skipped.

## Current Infrastructure Status

Terraform Plan identified 16 resources to add.

AWS infrastructure has not been deployed. Terraform Apply was intentionally not executed.

## Application

The planned EC2 instance installs Nginx using User Data.

The application URL will be available through the Elastic IP after deployment.

## Project Status

Terraform configuration, GitHub integration, OIDC authentication and CI/Plan automation completed.

AWS infrastructure deployment and live application validation remain pending.

# IAM permission update
# IAM website permission update
# S3 acceleration permission update

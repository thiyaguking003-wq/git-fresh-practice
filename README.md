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
10. Terraform Apply using workflow_dispatch
11. Terraform Outputs
12. Infrastructure Validation using curl
## Security

- GitHub Actions OIDC authentication
- IAM Role with custom permissions
- Repository and branch restricted Trust Policy
- No AWS access keys stored in GitHub
- Terraform state stored in private S3 backend

## Deployment Status

- Terraform configuration completed successfully.
- GitHub repository and workflow configured.
- AWS OIDC authentication verified.
- Terraform Format successful.
- Terraform Init successful.
- Terraform Validate successful.
- Terraform Plan successful.
- Plan Artifact uploaded successfully.
- AWS infrastructure successfully deployed using Terraform CLI.
- GitHub Actions Workflow Run #15 completed successfully.
- Terraform Apply completed successfully through GitHub Actions.
- Terraform Outputs displayed successfully.
- Infrastructure Validation completed successfully.
- GitHub Environment Required Reviewer protection configured.
- GitHub Actions CI and Plan workflow completed successfully.

## Current Infrastructure Status

- 16 AWS resources created successfully.
- VPC and two public subnets created.
- Internet Gateway and public route table configured.
- Web Security Group created.
- EC2 instance running.
- Elastic IP associated.
- S3 bucket created with versioning enabled.
- S3 server-side encryption enabled using AES256.
- S3 public access blocked.
- Final Terraform plan: No changes.

## Application

- Nginx installed and started using Terraform User Data.
- Application URL: http://13.206.125.229
- HTTP validation: 200 OK
- Website content verified successfully.

## Project Status

Terraform infrastructure deployment completed successfully.

GitHub Actions CI, Plan, Apply, Outputs and Infrastructure Validation completed successfully in Workflow Run #15.

Terraform Plan artifact uploaded successfully.

AWS infrastructure deployment and live application validation completed successfully.

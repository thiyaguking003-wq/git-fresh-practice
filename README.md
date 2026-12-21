# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## 1. Project Objective

Provision AWS infrastructure using Terraform and automate infrastructure deployment through GitHub Actions with secure AWS OIDC authentication.

## 2. Architecture

Developer → GitHub Repository → GitHub Actions → AWS OIDC → Terraform → AWS Infrastructure

### AWS Infrastructure

- Custom VPC: 10.0.0.0/16
- Two Public Subnets across two Availability Zones
- Internet Gateway
- Public Route Table and Associations
- Web Security Group
- Amazon EC2 Web Server
- Elastic IP
- Amazon S3 Bucket
- EC2 IAM Role and Instance Profile
- S3 Remote Terraform State

## 3. Terraform Project Structure

```text
project-03-terraform/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── backend.tf
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## 4. AWS Resources

Terraform provisions the VPC, two public subnets, Internet Gateway, public route table, route associations, Security Group, EC2 instance, Elastic IP, S3 bucket, IAM Role and Instance Profile.

## 5. Terraform Modules

### Networking Module
Creates the VPC, public subnets, Internet Gateway, public route table, route associations and web Security Group.

### Compute Module
Creates the EC2 IAM Role, Instance Profile, EC2 web server and Elastic IP.

## 6. Variables and Outputs

Configurable variables:
- AWS Region: ap-south-1
- Environment: dev
- VPC CIDR: 10.0.0.0/16
- Public Subnet CIDRs: 10.0.1.0/24 and 10.0.2.0/24
- Instance Type: t3.micro
- AMI ID: supplied through terraform.tfvars

Terraform outputs:
- VPC ID
- EC2 Instance ID
- Elastic IP
- Application URL
- S3 Bucket Name

## 7. Remote State and Locking

Terraform uses an Amazon S3 remote backend.

- State bucket: guvi-project03-tfstate-1797750128
- State key: project-03/terraform.tfstate
- Region: ap-south-1
- Encryption: enabled
- State locking: Terraform S3 native lockfile (use_lockfile = true)

Terraform state and plan files are excluded from Git using .gitignore.

## 8. S3 Security

The project S3 bucket is configured with:
- Versioning enabled
- AES256 server-side encryption
- Public access block enabled

## 9. EC2 Web Server

EC2 User Data automatically:
- Updates the operating system packages
- Installs Nginx
- Enables and starts Nginx
- Deploys a custom HTML landing page

The web server was successfully accessed through its Elastic IP during the deployment validation.

## 10. GitHub Actions CI/CD

The workflow includes:
1. Checkout
2. Configure AWS Credentials using OIDC
3. Setup Terraform
4. Terraform Format
5. Terraform Init
6. Terraform Validate
7. Terraform Plan
8. Upload Terraform Plan Artifact
9. Environment-protected optional Apply job
10. Terraform Apply
11. Terraform Outputs
12. Infrastructure Validation using curl

Pushes to the project-03 branch automatically trigger the CI and Plan job.

Apply is initiated manually using workflow_dispatch with run_apply=true and uses the terraform-apply GitHub Environment.

## 11. AWS Authentication and Security

- GitHub Actions authenticates to AWS using OIDC.
- No long-lived AWS access keys are configured in the workflow.
- OIDC trust policy restricts access to the configured repository branch and deployment environment.
- EC2 uses an IAM Role and Instance Profile.
- EC2 Security Group allows inbound HTTP traffic on port 80.
- Terraform state is stored remotely in S3 and excluded from Git.

Security review note: The GitHub Actions IAM policy contains some wildcard resource permissions for EC2 and S3 operations. These should be further restricted for stronger least-privilege security. The EC2 role currently has no additional permissions policy attached.

## 12. Deployment and Validation Evidence

The project was successfully deployed using Terraform and GitHub Actions.

Evidence captured during deployment includes:
- VPC and two public subnets
- Internet Gateway and route table
- Security Group
- Running EC2 instance
- Elastic IP
- S3 bucket configuration
- S3 versioning, encryption and public access protection
- Terraform state listing
- GitHub Actions successful workflow runs
- Terraform Plan artifact
- Terraform Apply and Outputs
- Nginx HTTP 200 response
- Website content validation
- GitHub repository and secret scanning

GitHub Actions successful execution evidence includes Workflow Runs #13 and #15.

## 13. Approval Configuration

The GitHub Environment `terraform-apply` has required reviewers configured. The repository owner is the configured reviewer, and Prevent self-review is not enabled. Therefore, this is an environment approval step, but it does not provide independent reviewer separation.

## 14. Current Infrastructure Status

The AWS training account automatically cleaned up previously deployed resources. The successful deployment and application validation screenshots represent the historical deployment state.

The previously validated application URL was:

http://13.206.125.229

This URL is historical and is not confirmed to be currently accessible after automatic cleanup.

## 15. Conclusion

This project demonstrates automated AWS infrastructure provisioning using Terraform, reusable modules, remote state management, S3 state locking, IAM OIDC authentication and GitHub Actions CI/CD.

Terraform Plan, Apply, Outputs and application HTTP validation were successfully demonstrated during deployment.

The repository contains the Terraform configuration, modules, workflow, README and supporting project files.

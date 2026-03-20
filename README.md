# Bedrock EKS Terraform
This repository contains the Terraform configuration to provision an Amazon EKS cluster tailored for the Bedrock RAG application.
This repository contains the Terraform configuration to provision a new VPC and an Amazon EKS cluster tailored for the Bedrock RAG application.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.2
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate permissions

## Usage

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Review the plan:
   ```bash
   terraform plan
   ```

3. Apply the infrastructure:
   ```bash
   terraform apply
   ```
# ecom-terraform

Terraform configuration for local infrastructure used by the e-commerce DevOps project.

## Scope

This repository manages local infrastructure for:

- Minikube profile setup
- PostgreSQL container
- Jenkins container
- Environment-specific local development values

## Structure

- `modules/` reusable Terraform modules
- `environments/` environment-specific tfvars files
- `backend/` state management notes
- root files for module composition, providers, variables, and outputs

## Environments

This project uses Terraform workspaces for:

- dev
- staging
- prod

## Basic Commands

Initialize:

terraform init

Create workspace:

terraform workspace new dev
terraform workspace new staging
terraform workspace new prod

Select workspace:

terraform workspace select dev

Plan:

terraform plan -var-file=environments/dev.tfvars

Apply:

terraform apply -var-file=environments/dev.tfvars

Outputs:

terraform output


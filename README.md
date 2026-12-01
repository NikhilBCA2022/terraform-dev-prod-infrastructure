# Day 20 - Terraform Dev and Prod Infrastructure

This project demonstrates reusable Terraform modules and separate
Dev and Prod environment configurations.

## Architecture

Each environment contains:

- One VPC
- One public subnet
- One private subnet
- One Internet Gateway
- Two route tables
- One Security Group
- Two EC2 instances

## Terraform modules

Reusable modules are stored in the modules directory.

Both environments call these modules independently.

## Remote state

Terraform state is stored in S3 with separate keys:

- day20/dev/terraform.tfstate
- day20/prod/terraform.tfstate

S3 versioning and encryption are enabled on the state bucket.
Terraform S3 lockfiles are enabled.

## Deploy Dev

    cd environments/dev
    terraform init
    terraform validate
    terraform plan
    terraform apply

## Deploy Prod

    cd environments/prod
    terraform init
    terraform validate
    terraform plan
    terraform apply

Review the plan and expected AWS costs before applying.

## GitHub Actions

Pull requests run formatting and validation checks.
Pushes to main generate plans using AWS OIDC.
Applying requires a manual workflow dispatch and a protected
GitHub environment named terraform-apply.

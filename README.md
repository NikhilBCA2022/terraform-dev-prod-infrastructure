# 🚀 Multi-Environment AWS Infrastructure Using Terraform

A modular Infrastructure as Code (IaC) project that provisions separate Development and Production environments on AWS using Terraform, reusable modules, Amazon S3 remote state management, and GitHub Actions CI/CD with AWS OIDC authentication.

> **Project status:** Terraform formatting, validation, and planning completed successfully for both environments. Terraform Apply was intentionally not executed to avoid unnecessary AWS infrastructure costs.

## 🏗️ Architecture

![AWS Terraform Architecture](day20_terraform_architecture.png)

The architecture consists of two independent AWS environments managed through reusable Terraform modules.

### Architecture components

- GitHub repository for Terraform source code.
- GitHub Actions for CI/CD automation.
- AWS IAM OIDC Identity Provider for secure authentication.
- IAM role assumed by GitHub Actions.
- Amazon S3 for remote Terraform state.
- Separate Dev and Prod VPCs.
- Public and private subnets.
- Internet Gateways and route tables.
- Security Groups and EC2 instances.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| GitHub | Source code management |
| GitHub Actions | CI/CD automation |
| AWS IAM | Identity and access management |
| OIDC | Secure GitHub-to-AWS authentication |
| Amazon S3 | Remote Terraform state |
| EC2 | Compute infrastructure |
| VPC | Network isolation |

## 📁 Project Structure

```text
terraform-dev-prod-infrastructure/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── vpc/
│   ├── subnet/
│   ├── igw/
│   ├── route-table/
│   ├── security-group/
│   └── ec2/
│
├── dev/
│   ├── backend.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── prod/
│   ├── backend.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── .gitignore
└── README.md
```

## 🌐 Infrastructure Design

### Development Environment

| Resource | Configuration |
|---|---|
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| Availability Zone | ap-south-1a |
| EC2 Instances | 2 |
| Instance Type | t3.micro |

### Production Environment

| Resource | Configuration |
|---|---|
| VPC CIDR | 10.1.0.0/16 |
| Public Subnet | 10.1.1.0/24 |
| Private Subnet | 10.1.2.0/24 |
| Availability Zone | ap-south-1a |
| EC2 Instances | 2 |
| Instance Type | t3.micro |

Both environments have separate VPCs and independently managed Terraform state.

**Note:** The private instances are not configured with NAT Gateway access. Security Groups currently allow outbound traffic but have no inbound rules.

## 🧩 Reusable Terraform Modules

Instead of writing infrastructure configurations repeatedly, reusable modules were created.

| Module | Responsibility |
|---|---|
| VPC | Creates the virtual private cloud |
| Subnet | Creates public and private subnets |
| IGW | Creates and attaches an Internet Gateway |
| Route Table | Creates route tables and associations |
| Security Group | Defines network access rules |
| EC2 | Defines compute instances |

Both environments reuse these modules with different input variables.

This makes the infrastructure easier to maintain, reuse, and extend.

## 💾 Remote State Management

Terraform state is stored remotely in Amazon S3.

**State bucket:** `nikhil-day20-tfstate-113903681860`

Separate state files are maintained for each environment:

```text
day20/dev/terraform.tfstate
day20/prod/terraform.tfstate
```

### State management features

- S3 versioning enabled.
- Server-side encryption enabled.
- Public access blocked.
- Native S3 state locking using Terraform's `use_lockfile = true`.

Remote state management helps maintain a centralized state location and supports collaboration.

## 🔐 GitHub Actions with AWS OIDC

GitHub Actions is integrated with AWS using OpenID Connect (OIDC).

Instead of storing long-lived AWS access keys in GitHub Secrets, GitHub Actions assumes an AWS IAM role and receives temporary credentials.

### Authentication flow

1. GitHub Actions requests an OIDC token.
2. AWS IAM OIDC Identity Provider recognizes GitHub as the identity provider.
3. The IAM role trust policy validates the repository and permitted identity.
4. AWS STS provides temporary credentials.
5. GitHub Actions uses those credentials to communicate with AWS.

### IAM configuration

**IAM Role:** `GitHubActionsTerraformRole`

**GitHub Repository Variable:**

`AWS_ROLE_ARN`

The repository variable contains the IAM role ARN used by the workflow.

The role has permissions required for the Terraform infrastructure operations in this learning project.

## ⚙️ CI/CD Workflow

The GitHub Actions workflow includes three main stages.

### 1. Validate

Runs for pull requests.

- Terraform formatting check.
- Terraform initialization without backend configuration.
- Terraform validation.
- Separate validation for Dev and Prod.

### 2. Plan

Runs after changes are pushed to the main branch.

- Authenticates with AWS using OIDC.
- Initializes Terraform.
- Generates Terraform execution plans.
- Stores plan files as GitHub Actions artifacts.

### 3. Apply

Manual workflow dispatch with an explicit Apply input.

The Apply stage is designed to use the previously generated plan artifact rather than creating an entirely new plan.

This provides an additional control before infrastructure provisioning.

## 🧪 Validation Results

Both Dev and Prod environments successfully passed the GitHub Actions validation and planning stages.

| Environment | Terraform Plan |
|---|---|
| Dev | 12 resources to add |
| Prod | 12 resources to add |
| Total | 24 resources to add |

No changes or destructions were identified in the generated plans.

**Important:** These are planned resources, not deployed AWS resources. Terraform Apply was intentionally skipped.

## 🔥 Challenges and Learning Outcomes

During this project, I worked through several practical infrastructure automation challenges.

### 1. Understanding Terraform Modules

Learned how to divide infrastructure into reusable modules and pass configuration through variables and outputs.

### 2. Managing Terraform State

Configured S3 remote state management and explored native state locking to prevent concurrent state modifications.

### 3. Secure AWS Authentication

Integrated GitHub Actions with AWS using OIDC instead of storing permanent AWS credentials in GitHub.

### 4. Multi-Environment Management

Designed separate Dev and Prod environments with different network CIDR ranges while reusing the same Terraform modules.

### 5. CI/CD Workflow Design

Separated formatting, validation, planning, and manual deployment stages to introduce better control over infrastructure changes.

## 💰 Cost and Deployment Considerations

This project was designed with cost awareness.

Terraform Apply was intentionally not executed.

The planned infrastructure includes EC2 instances and other AWS networking resources that may incur charges when provisioned.

The S3 state bucket is configured separately and may incur storage and request charges.

Always review Terraform plans and AWS pricing before provisioning resources.

## 🚀 Future Improvements

Potential improvements for the next iteration:

- Add Application Load Balancer.
- Implement Auto Scaling Groups.
- Introduce NAT Gateway where required.
- Integrate Terraform security scanning.
- Add cost estimation using Infracost.
- Improve IAM permissions using least-privilege policies.
- Add monitoring and logging.
- Integrate the Terraform workflow into a larger application deployment pipeline.

## 🎯 Key Takeaway

This project provided hands-on experience with Infrastructure as Code, AWS networking, reusable Terraform modules, remote state management, IAM, OIDC authentication, and GitHub Actions automation.

The goal was not just to create cloud resources, but to understand how infrastructure can be structured, validated, secured, and managed through an automated workflow.

---

**Built as part of my DevOps and Cloud Engineering learning journey.**

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

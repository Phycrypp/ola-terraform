# 🌸 Browed by Olá — Infrastructure as Code

> Production AWS infrastructure for [olabrows.store](https://olabrows.store), managed entirely with Terraform.

---

## Overview

This repository contains the complete Infrastructure as Code (IaC) for the Browed by Olá e-commerce platform. All AWS resources are defined, versioned, and reproducible using Terraform — no manual console configuration required.

---

## Architecture

```
                        ┌─────────────────────────────┐
                        │        Route 53 DNS          │
                        │   olabrows.store (Failover)  │
                        └──────────┬──────────────────┘
                                   │
                  ┌────────────────┴────────────────┐
                  │                                  │
          ┌───────▼───────┐                ┌────────▼──────┐
          │  Blue Server  │                │ Green Server  │
          │  EC2 t3.micro │                │  EC2 t3.micro │
          │  us-east-1    │                │  us-east-1    │
          └───────┬───────┘                └───────────────┘
                  │
          ┌───────▼───────┐
          │  AWS ECR       │
          │  Docker Images │
          └───────────────┘
```

## Infrastructure Components

| Resource | Type | Description |
|----------|------|-------------|
| `aws_instance.blue` | EC2 t3.micro | Primary web server |
| `aws_instance.green` | EC2 t3.micro | Failover web server |
| `aws_ecr_repository` | ECR | Docker image registry |
| `aws_security_group` | SG | Firewall rules (80, 443, 22, 8081) |
| `aws_route53_zone` | Route 53 | DNS management |

## Tech Stack

- **IaC:** Terraform
- **Cloud:** AWS (EC2, ECR, Route 53, Security Groups)
- **Region:** us-east-1
- **OS:** Amazon Linux 2023
- **Instance:** t3.micro

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) configured
- AWS IAM user with EC2, ECR, and Route 53 permissions

## Usage

### Clone the repository

```bash
git clone https://github.com/Phycrypp/ola-terraform.git
cd ola-terraform
```

### Initialize Terraform

```bash
terraform init
```

### Review the plan

```bash
terraform plan
```

### Apply infrastructure

```bash
terraform apply
```

### View outputs

```bash
terraform output
```

Expected outputs:
```
blue_server_ip    = "54.85.135.163"
green_server_ip   = "3.239.170.164"
ecr_repository_url = "058264073944.dkr.ecr.us-east-1.amazonaws.com/olabrows-site"
```

## File Structure

```
ola-terraform/
├── main.tf           # Core infrastructure resources
├── variables.tf      # Input variables
├── outputs.tf        # Output values
└── .gitignore        # Excludes state files and secrets
```

## Security

- Terraform state files are excluded from version control
- `.tfvars` files containing secrets are gitignored
- IAM least-privilege principle applied

## Related Repositories

- [ola-brows](https://github.com/Phycrypp/ola-brows) — Frontend website + CI/CD pipeline
- [olabrows-api](https://github.com/Phycrypp/olabrows-api) — Spring Boot REST API

## Live Infrastructure

- 🌐 [olabrows.store](https://olabrows.store) — Production website
- 🔗 [api.olabrows.store](https://api.olabrows.store) — REST API
- 🔐 [admin.olabrows.store](https://admin.olabrows.store) — Admin dashboard

---

*Built with ❤️ by [Phycrypp](https://github.com/Phycrypp)*

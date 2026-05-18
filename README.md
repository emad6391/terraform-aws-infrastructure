# 🚀 terraform-aws-infrastructure

Reusable AWS infrastructure platform built with Terraform using a modular and production-oriented architecture.

This project demonstrates Infrastructure as Code (IaC) principles for provisioning and managing AWS infrastructure in a scalable and maintainable way.

---

# 🧠 Overview

This repository provisions AWS infrastructure using reusable Terraform modules and environment-based configurations.

The infrastructure currently includes:

- VPC networking
- Security groups
- IAM roles and policies
- EC2 instances
- RDS database provisioning
- Route53 DNS configuration
- Secrets Manager integration
- Monitoring and notifications
- Multi-environment support

---

# 🏗️ Architecture

text
User
  ↓
Route53
  ↓
EC2 Application
  ↓
RDS Database
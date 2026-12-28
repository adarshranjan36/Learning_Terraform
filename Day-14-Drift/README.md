# Terraform Drift Detection – AWS EC2

## 📌 Project Overview

This project demonstrates the concept of **Terraform Drift Detection** using AWS EC2.

Terraform Drift occurs when someone manually modifies infrastructure outside Terraform, causing a difference between the actual infrastructure and the desired configuration defined in Terraform files.

In this project, I use Terraform to create an AWS EC2 instance and demonstrate how to detect and manage infrastructure drift.

## 🎯 Project Objectives

- Understand Terraform Drift.
- Create an EC2 instance using Terraform.
- Identify configuration differences between Terraform and AWS.
- Detect manual infrastructure changes.
- Understand Terraform state management.
- Learn how to reconcile infrastructure with the desired configuration.

## 🛠️ Technologies Used

- Terraform
- AWS
- Amazon EC2
- AWS CLI
- Infrastructure as Code (IaC)

## 📂 Project Structure

```text
Terraform-Drift/
│
├── main.tf
├── provider.tf
└── README.md
```

### File Descriptions

| File | Description |
|---|---|
| `main.tf` | Defines the AWS EC2 instance configuration. |
| `provider.tf` | Configures the AWS provider and credentials profile. |
| `README.md` | Contains project documentation. |

## ⚙️ Terraform Configuration

### 1. AWS Provider

Configures Terraform to connect to AWS.

```hcl
provider "aws" {
  region  = "us-west-2"
  profile = "dev"
}
```

### 2. EC2 Instance

Creates an EC2 instance with the specified AMI, instance type, key pair, and tags.

```hcl
resource "aws_instance" "ec2" {
  ami           = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name      = "adarsh"

  tags = {
    Name = "ec2-server"
  }
}
```

## 🚀 Project Implementation Steps

### Step 1: Configure AWS CLI

Configure AWS credentials:

```bash
aws configure --profile dev
```

### Step 2: Initialize Terraform

```bash
terraform init
```

Downloads the required AWS provider and initializes the Terraform working directory.

### Step 3: Validate Configuration

```bash
terraform validate
```

Checks the Terraform configuration for errors.

### Step 4: Review Infrastructure

```bash
terraform plan
```

Displays the infrastructure changes Terraform intends to perform.

### Step 5: Create EC2 Instance

```bash
terraform apply
```

Type `yes` to confirm.

Terraform will create an EC2 instance with the configuration defined in `main.tf`.

## 🔍 Understanding Terraform Drift

### What is Drift?

Terraform Drift occurs when actual AWS infrastructure is modified outside Terraform.

For example:

Initially, Terraform creates an EC2 instance with:

```text
Instance Type: t3.micro
```

Now, manually change the instance type through AWS Console:

```text
Instance Type: t3.small
```

Now the actual AWS infrastructure differs from the Terraform configuration.

This difference is called **Configuration Drift**.

### Step 6: Detect Infrastructure Drift

Run:

```bash
terraform plan
```

Terraform refreshes its knowledge of the actual infrastructure and compares it with the desired configuration.

It should identify the difference:

```text
~ resource "aws_instance" "ec2" {
    ~ instance_type = "t3.small" -> "t3.micro"
  }
```

The `~` symbol indicates that Terraform plans to update the resource.

### Step 7: Fix Terraform Drift

If you want to restore the original configuration, execute:

```bash
terraform apply
```

Terraform will attempt to change the instance type back to `t3.micro`.

### Step 8: Refresh Terraform State

To check for infrastructure changes without planning normal infrastructure modifications:

```bash
terraform plan -refresh-only
```

To update the Terraform state file with the actual infrastructure information:

```bash
terraform apply -refresh-only
```

**Note:** Refresh-only updates the Terraform state. It does not change the actual AWS infrastructure.

## 📋 Important Terraform Commands

| Command | Description |
|---|---|
| `terraform init` | Initializes Terraform. |
| `terraform validate` | Validates configuration files. |
| `terraform fmt` | Formats Terraform files. |
| `terraform plan` | Detects drift and displays planned changes. |
| `terraform apply` | Applies the desired infrastructure configuration. |
| `terraform plan -refresh-only` | Shows proposed state refresh changes. |
| `terraform apply -refresh-only` | Updates Terraform state with actual infrastructure information. |
| `terraform show` | Displays the current Terraform state. |
| `terraform state list` | Lists resources tracked by Terraform. |

## 📚 Key Learnings

Through this project, I learned:

- What Terraform Drift is.
- How infrastructure drift occurs.
- How to detect manual changes in AWS.
- How Terraform compares configuration, state, and actual infrastructure.
- How to use `terraform plan` for drift detection.
- How to reconcile infrastructure using `terraform apply`.
- How to use refresh-only mode.
- The importance of maintaining consistent infrastructure through Infrastructure as Code.

## 🧹 Destroy Infrastructure

After completing the project, destroy the resources created by Terraform:

```bash
terraform destroy
```

Type `yes` to confirm.

This removes the EC2 instance managed by this Terraform configuration.

## 🔐 Security Considerations

- Never upload AWS credentials to GitHub.
- Avoid committing Terraform state files.
- Use IAM permissions following the principle of least privilege.
- Restrict SSH access to trusted IP addresses.
- Keep sensitive information secure.

## 👨‍💻 Author

**Adarsh Ranjan**

BE – Computer Science & Engineering

Currently learning and exploring:

- DevOps
- AWS
- Terraform
- Docker
- Kubernetes

---

⭐ If you find this project useful, feel free to explore and learn from it!
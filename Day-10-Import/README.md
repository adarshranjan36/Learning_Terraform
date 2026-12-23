# AWS S3 Bucket Management Using Terraform

## 📌 Project Overview

This project demonstrates how to manage an existing AWS S3 bucket using **Terraform**.

The main objective is to import an already existing S3 bucket, which was created manually through the AWS Management Console, into Terraform state and manage it using Infrastructure as Code (IaC).

## 🛠️ Technologies Used

- Terraform
- AWS (Amazon Web Services)
- AWS S3
- Git & GitHub

## 📂 Project Structure

```text
terraform-s3-import/
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfstate
└── README.md
```

> Note: Do not commit `terraform.tfstate` or sensitive files to GitHub.

## ⚙️ Prerequisites

Before starting, make sure you have:

1. An AWS account.
2. AWS CLI installed.
3. Terraform installed.
4. AWS credentials configured.
5. An existing S3 bucket.

Configure AWS credentials:

```bash
aws configure
```

Verify your AWS identity:

```bash
aws sts get-caller-identity
```

## 🚀 Implementation Steps

### Step 1: Create an S3 Bucket

Create an S3 bucket through the AWS Management Console.

For example:

```text
Bucket Name: my-terraform-demo-bucket
Region: ap-south-1
```

### Step 2: Configure AWS Provider

Create `provider.tf`.

```hcl
provider "aws" {
  region = "ap-south-1"
}
```

### Step 3: Define S3 Resource

Create `main.tf`.

```hcl
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-terraform-demo-bucket"

  tags = {
    Name        = "Terraform Managed Bucket"
    Environment = "Dev"
  }
}
```

**Important:** The bucket name must match your existing S3 bucket name.

### Step 4: Initialize Terraform

Run:

```bash
terraform init
```

This initializes the Terraform working directory and downloads the AWS provider.

### Step 5: Import Existing S3 Bucket

Use the following command:

```bash
terraform import aws_s3_bucket.my_bucket my-terraform-demo-bucket
```

Here:

- `aws_s3_bucket` – AWS S3 resource type.
- `my_bucket` – Terraform resource name.
- `my-terraform-demo-bucket` – Existing S3 bucket name.

### Step 6: Verify Terraform State

Check imported resources:

```bash
terraform state list
```

Expected output:

```text
aws_s3_bucket.my_bucket
```

To view bucket details:

```bash
terraform state show aws_s3_bucket.my_bucket
```

### Step 7: Check Terraform Plan

Run:

```bash
terraform plan
```

Terraform compares your configuration with the imported infrastructure.

Review the proposed changes before applying them.

### Step 8: Manage S3 Bucket

You can now manage the bucket using Terraform.

For example, update its tags:

```hcl
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-terraform-demo-bucket"

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}
```

Apply changes:

```bash
terraform apply
```

## 📚 Important Terraform Commands

| Command | Description |
|---|---|
| `terraform init` | Initialize Terraform |
| `terraform validate` | Validate configuration |
| `terraform fmt` | Format Terraform files |
| `terraform plan` | Preview infrastructure changes |
| `terraform import` | Import existing resources |
| `terraform state list` | List managed resources |
| `terraform state show` | Display resource details |
| `terraform apply` | Apply infrastructure changes |
| `terraform destroy` | Destroy managed infrastructure |

## 🔐 Security Best Practices

- Never upload AWS access keys or secret keys to GitHub.
- Add `.terraform/` to `.gitignore`.
- Do not commit `terraform.tfstate` or `terraform.tfstate.backup`.
- Use IAM roles or environment-based credentials.
- Enable state encryption and secure remote state storage for team environments.

## 📄 .gitignore

Create a `.gitignore` file:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfvars
*.tfplan
crash.log
```

## 🎯 Learning Outcomes

After completing this project, you will understand:

- How to manage AWS S3 using Terraform.
- How Terraform Import works.
- How to import manually created AWS resources.
- How Terraform maintains infrastructure state.
- How to manage AWS infrastructure using Infrastructure as Code.

## 👨‍💻 Author

**Adarsh Ranjan**

BE – Computer Science & Engineering

Interested in Cloud Computing, AWS, DevOps, Docker, Kubernetes and Terraform.

---

⭐ If you find this project useful, feel free to star the repository!
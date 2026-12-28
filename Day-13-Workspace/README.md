# Terraform Workspace – Managing Multiple Environments

## 📌 Project Overview

This project demonstrates how to use **Terraform Workspaces** to manage multiple infrastructure environments using the same Terraform configuration files.

Terraform Workspaces allow us to maintain separate state files for different environments, such as Development, Testing, and Production.

In this project, I use Terraform Workspaces to create separate AWS S3 buckets for different environments without writing separate Terraform configurations.

## 🎯 Project Objectives

- Understand Terraform Workspaces.
- Create and manage multiple workspaces.
- Use the `terraform.workspace` expression.
- Generate unique identifiers using the Random Provider.
- Create separate S3 buckets for different environments.
- Understand how Terraform maintains separate state files.

## 🛠️ Technologies Used

- Terraform
- AWS
- Amazon S3
- Random Provider
- AWS CLI

## 📂 Project Structure

```text
Terraform-Workspace/
│
├── main.tf
├── provider.tf
├── output.tf
└── README.md
```

### File Descriptions

| File | Description |
|---|---|
| `main.tf` | Defines the Random ID and AWS S3 bucket resources. |
| `provider.tf` | Configures the AWS and Random providers. |
| `output.tf` | Displays useful information about created resources. |
| `README.md` | Contains project documentation. |

## ⚙️ Terraform Concepts Implemented

### 1. Terraform Workspace

A workspace allows us to manage multiple instances of infrastructure using the same Terraform configuration but with separate state files.

Example environments:

- `dev` – Development environment.
- `test` – Testing environment.
- `prod` – Production environment.

### 2. Random Provider

The Random Provider generates a random identifier to help create unique S3 bucket names.

```hcl
resource "random_id" "rndm" {
  byte_length = 8
}
```

Here, `byte_length = 8` generates 8 random bytes represented by 16 hexadecimal characters.

### 3. AWS S3 Bucket

Creates an S3 bucket with a name based on the currently selected workspace and a random identifier.

```hcl
resource "aws_s3_bucket" "bkt" {
  bucket = "demo-bucket-${terraform.workspace}-${random_id.rndm.hex}"
}
```

Here:

- `terraform.workspace` returns the current workspace name.
- `random_id.rndm.hex` returns the generated random hexadecimal value.

Example bucket names:

```text
demo-bucket-dev-a8f92c123456abcd
demo-bucket-test-b7f82c123456efgh
demo-bucket-prod-c9f72d123456ijkl
```

Each workspace creates its own S3 bucket with a different name.

## 🚀 Project Implementation Steps

### Step 1: Configure AWS CLI

Configure your AWS credentials:

```bash
aws configure
```

Provide your:

- AWS Access Key ID
- AWS Secret Access Key
- Default region
- Default output format

### Step 2: Initialize Terraform

```bash
terraform init
```

Initializes Terraform and downloads the required provider plugins.

### Step 3: Validate Configuration

```bash
terraform validate
```

Checks the Terraform configuration for syntax and structural errors.

### Step 4: Create Development Workspace

```bash
terraform workspace new dev
```

Creates and automatically switches to the development workspace.

### Step 5: Create S3 Bucket in Dev

```bash
terraform plan
terraform apply
```

Creates an S3 bucket associated with the development workspace.

### Step 6: Create Testing Workspace

```bash
terraform workspace new test
```

Create the S3 bucket:

```bash
terraform apply
```

### Step 7: Create Production Workspace

```bash
terraform workspace new prod
```

Create the S3 bucket:

```bash
terraform apply
```

Now you have three separate workspaces managing separate S3 buckets.

## 📋 Terraform Workspace Commands

| Command | Description |
|---|---|
| `terraform workspace show` | Displays the current workspace. |
| `terraform workspace list` | Lists all available workspaces. |
| `terraform workspace new dev` | Creates a new workspace. |
| `terraform workspace select dev` | Switches to an existing workspace. |
| `terraform workspace delete dev` | Deletes a workspace. |

## 📁 Terraform State Management

Terraform maintains a separate state for each workspace.

With the local backend, the directory structure looks like:

```text
terraform-project/
│
├── main.tf
├── provider.tf
│
└── terraform.tfstate.d/
    ├── dev/
    │   └── terraform.tfstate
    │
    ├── test/
    │   └── terraform.tfstate
    │
    └── prod/
        └── terraform.tfstate
```

Each workspace maintains its own infrastructure state.

This allows Terraform to track resources independently across different environments.

**Note:** When using remote backends, Terraform manages workspace-specific state through the backend's own storage mechanism.

## 🧹 Destroy Infrastructure

To destroy resources in a particular workspace, first select the workspace.

For example, to destroy the development environment:

```bash
terraform workspace select dev
```

Then execute:

```bash
terraform destroy
```

Repeat the same process for `test` and `prod` if you want to delete all the created S3 buckets.

## 🔐 Security Considerations

- Never upload AWS credentials to GitHub.
- Never commit Terraform state files.
- Use IAM permissions following the principle of least privilege.
- Protect sensitive information.
- Use separate AWS accounts or backends when stronger environment isolation is required.

## 📚 Key Learnings

Through this project, I learned:

- What Terraform Workspaces are.
- How to create, list, select, and delete workspaces.
- How to use the `terraform.workspace` expression.
- How to generate unique resource names using the Random Provider.
- How to manage multiple environments using the same Terraform configuration.
- How Terraform maintains separate state files.
- How to manage AWS S3 infrastructure using Terraform.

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
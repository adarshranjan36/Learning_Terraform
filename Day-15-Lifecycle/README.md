# Terraform Lifecycle Rules

## 📌 Overview

This project demonstrates how to use **Terraform Lifecycle Rules** to control how Terraform creates, updates, and destroys AWS resources.

Terraform provides lifecycle rules that help manage infrastructure safely and avoid accidental resource deletion.

In this project, we use AWS EC2 and S3 resources to understand lifecycle management.

## 🛠️ Technologies Used

- Terraform
- AWS
- AWS EC2
- AWS S3
- AWS CLI

## 📂 Project Structure

```text
Terraform-Lifecycle/
│
├── main.tf
├── provider.tf
└── README.md
```

## ⚙️ AWS Provider Configuration

The AWS provider is configured with:

- **Region:** us-west-2
- **Profile:** dev

```hcl
provider "aws" {
  region  = "us-west-2"
  profile = "dev"
}
```

## 🔑 Terraform Lifecycle Rules

Terraform provides three important lifecycle arguments:

### 1. create_before_destroy

This argument creates a replacement resource before destroying the existing resource.

**Example from this project:**

```hcl
resource "aws_instance" "ec2" {
  ami           = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"
  key_name      = "adarsh"

  tags = {
    Name = "ec2-server"
  }

  lifecycle {
    create_before_destroy = true
  }
}
```

**How it works:**

1. Terraform identifies that an EC2 instance needs replacement.
2. It creates the new instance first.
3. After successful creation, it destroys the old instance.

**Benefit:** Helps reduce downtime during resource replacement.

### 2. prevent_destroy

This argument prevents Terraform from destroying a resource while the lifecycle rule remains configured.

**Example from this project:**

```hcl
resource "aws_s3_bucket" "bucket" {
  bucket = "adarshcbz.space"

  lifecycle {
    prevent_destroy = false
  }
}
```

Here, `prevent_destroy = false` means Terraform is allowed to destroy the bucket.

If you change it to:

```hcl
lifecycle {
  prevent_destroy = true
}
```

Terraform will reject a planned destruction of this resource while the protection remains in the configuration.

**Benefit:** Helps protect important resources from accidental deletion.

### 3. ignore_changes

This argument tells Terraform to ignore changes to specified resource attributes after creation.

**Example:**

```hcl
resource "aws_instance" "ec2" {
  ami           = "ami-004dd039b50a07bdf"
  instance_type = "t3.micro"

  tags = {
    Name = "ec2-server"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}
```

If someone manually changes the EC2 tags through the AWS Console, Terraform will ignore those tag changes during planning.

**Benefit:** Useful when certain resource attributes are managed outside Terraform.

## 🚀 Terraform Commands

Initialize the Terraform project:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Format Terraform files:

```bash
terraform fmt
```

Preview infrastructure changes:

```bash
terraform plan
```

Create AWS resources:

```bash
terraform apply
```

View Terraform-managed resources:

```bash
terraform state list
```

Destroy AWS resources:

```bash
terraform destroy
```

**Note:** If `prevent_destroy = true` is configured, Terraform will block the planned destruction of that resource while the rule remains in the configuration.

## 📚 What I Learned

Through this project, I learned:

- How Terraform lifecycle rules work.
- How to control resource replacement.
- How to prevent accidental resource deletion.
- How to ignore selected resource attribute changes.
- How lifecycle rules help manage AWS infrastructure safely.

## 👨‍💻 Author

Adarsh Ranjan
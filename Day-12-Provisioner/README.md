# Terraform: File Transfer From Local to Remote Server

## 📌 Project Overview

This project demonstrates how to automate file transfer from a local machine to a remote AWS EC2 instance using **Terraform**.

Terraform provisions an EC2 instance, establishes an SSH connection, transfers a local file to the remote server, and executes commands to install and configure the Apache web server.

The project also demonstrates how to use different Terraform provisioners to automate infrastructure-related tasks.

## 🎯 Project Objectives

- Create an AWS EC2 instance using Terraform.
- Retrieve existing AWS resources using data sources.
- Establish an SSH connection with the EC2 instance.
- Transfer files from a local machine to a remote server.
- Execute commands on the local machine.
- Execute commands on the remote EC2 instance.
- Install and configure Apache automatically.
- Display EC2 instance details using Terraform outputs.

## 🛠️ Technologies Used

- **Terraform:** Infrastructure as Code (IaC).
- **AWS EC2:** Virtual server hosting.
- **AWS VPC:** Virtual Private Cloud.
- **AWS Security Groups:** Network traffic control.
- **SSH:** Secure remote connection.
- **Ubuntu:** Operating system.
- **Apache:** Web server.
- **AWS CLI:** AWS authentication and configuration.

## 📂 Project Structure

```text
File-Transfer-Terraform/
│
├── main.tf
├── provider.tf
├── output.tf
├── hello.txt
├── adarsh.pem
├── private_ip.txt
└── README.md
```

### File Descriptions

| File | Description |
|---|---|
| `main.tf` | Creates EC2 and configures provisioners. |
| `provider.tf` | Configures the AWS provider. |
| `output.tf` | Displays EC2 instance information. |
| `hello.txt` | Local file transferred to EC2. |
| `adarsh.pem` | Private SSH key for authentication. |
| `private_ip.txt` | Stores the EC2 private IP address. |
| `README.md` | Project documentation. |

## ⚙️ Terraform Concepts Implemented

### 1. AWS Provider

Connects Terraform to AWS using the configured region and AWS CLI profile.

### 2. Data Sources

Uses Terraform data sources to retrieve existing AWS resources, such as:

- Default VPC.
- Default Security Group.

### 3. EC2 Instance

Creates an EC2 instance with the specified AMI, instance type, and key pair.

### 4. File Provisioner

Transfers a file from the local machine to the remote EC2 instance.

```hcl
provisioner "file" {
  source      = "hello.txt"
  destination = "/home/ubuntu/hello.txt"
}
```

### 5. Local-Exec Provisioner

Executes commands on the local machine.

In this project, it saves the private IP address of the EC2 instance into `private_ip.txt`.

### 6. Connection Block

Establishes an SSH connection between the local machine and the remote EC2 instance using a private key.

### 7. Remote-Exec Provisioner

Executes commands on the remote EC2 instance.

Commands include:

```bash
sudo apt update -y
sudo apt install apache2 -y
sudo systemctl start apache2
sudo systemctl enable apache2
```

These commands update Ubuntu packages, install Apache, start the web server, and enable it at system startup.

### 8. Terraform Outputs

Displays useful EC2 information, including:

- Instance ID.
- Public IP address.
- Private IP address.
- SSH connection command.

## 🚀 Project Execution Steps

### Step 1: Configure AWS CLI

Configure your AWS credentials using:

```bash
aws configure --profile dev
```

Provide your AWS Access Key, Secret Access Key, and default region.

### Step 2: Initialize Terraform

```bash
terraform init
```

Downloads the required provider plugins and initializes the working directory.

### Step 3: Validate Configuration

```bash
terraform validate
```

Checks the Terraform configuration for syntax and configuration errors.

### Step 4: Format Terraform Files

```bash
terraform fmt
```

Formats Terraform configuration files.

### Step 5: Review Infrastructure Changes

```bash
terraform plan
```

Displays the infrastructure changes Terraform intends to perform.

### Step 6: Create Infrastructure

```bash
terraform apply
```

Type `yes` to confirm.

Terraform will:
1. Create the EC2 instance.
2. Establish an SSH connection.
3. Transfer `hello.txt` to the remote server.
4. Save the private IP address locally.
5. Install Apache.
6. Start and enable Apache.

### Step 7: Connect to EC2

Use the public IP displayed in Terraform outputs.

```bash
ssh -i adarsh.pem ubuntu@<PUBLIC_IP>
```

### Step 8: Verify File Transfer

Check whether the file exists:

```bash
ls /home/ubuntu/
```

Read the transferred file:

```bash
cat /home/ubuntu/hello.txt
```

Expected output:

```text
File Transfer From Local To Remote Server.
```

### Step 9: Verify Apache Installation

```bash
sudo systemctl status apache2
```

Apache should show an active status.

## 📤 Expected Results

After successful execution:

- An EC2 instance is created in AWS.
- The local `hello.txt` file is transferred to the EC2 instance.
- The EC2 private IP is saved in `private_ip.txt`.
- Apache is installed and running.
- Terraform displays the EC2 instance details.

## 🔐 Security Considerations

- Never upload private SSH keys (`.pem`) to GitHub.
- Add private keys and AWS credentials to `.gitignore`.
- Restrict SSH access to your own public IP address.
- Never expose AWS Secret Access Keys.
- Use appropriate IAM permissions.
- Rotate any private key that has been publicly shared.

Example `.gitignore`:

```gitignore
*.pem
.terraform/
terraform.tfstate
terraform.tfstate.backup
private_ip.txt
```

## 🧹 Destroy Infrastructure

After completing the project, destroy the resources created by Terraform to avoid unnecessary AWS charges.

```bash
terraform destroy
```

Type `yes` to confirm.

**Note:** Terraform provisioners are primarily useful for certain bootstrapping and automation scenarios. For larger production environments, consider AWS Systems Manager, cloud-init, or configuration management tools.

## 📚 Key Learnings

Through this project, I learned:

- Infrastructure as Code using Terraform.
- AWS EC2 instance provisioning.
- Terraform data sources.
- Terraform file provisioner.
- Terraform local-exec provisioner.
- Terraform remote-exec provisioner.
- SSH authentication.
- Automated file transfer.
- Automated Apache installation.
- Terraform output variables.

## 👨‍💻 Author

**Adarsh Ranjan**

BE – Computer Science & Engineering

Learning and exploring DevOps, AWS, Terraform, Docker, and Kubernetes.
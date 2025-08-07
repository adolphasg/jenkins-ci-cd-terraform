# Jenkins CI/CD Server on AWS with Terraform

This project shows you how to automatically set up a Jenkins server on Amazon Web Services (AWS) using Terraform. Jenkins is a popular tool for automating software builds, tests, and deployments. By using Terraform, you can create, update, or delete your Jenkins environment with just a few commands, making your setup repeatable and easy to manage.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Why This Project?](#why-this-project)
- [How It Works](#how-it-works)
- [Prerequisites](#prerequisites)
- [Getting Started (Step-by-Step)](#getting-started-step-by-step)
- [Accessing Jenkins](#accessing-jenkins)
- [Key Outcomes](#key-outcomes)
- [Common Challenges and Solutions](#common-challenges-and-solutions)
- [Cleanup](#cleanup)
- [License](#license)

---

## Project Overview

This project uses Terraform to create:
- An EC2 server running Jenkins in your AWS account
- A secure S3 bucket for storing Jenkins build files (artifacts)
- Security settings so only you can access the server via SSH, and Jenkins is available on port 8080
- All resources are created, managed, and deleted using code

---

## Why This Project?

Setting up Jenkins by hand can be slow, error-prone, and hard to repeat. With Terraform, you can:
- Deploy Jenkins the same way every time
- Track changes to your infrastructure in code
- Quickly spin up or tear down your CI/CD environment

---

## How It Works

1. **Terraform** reads the code in this repo and creates the necessary AWS resources.
2. An **EC2 instance** is launched and automatically installs Jenkins using a startup script.
3. A **Security Group** is set up to allow only your IP for SSH and open port 8080 for Jenkins.
4. An **S3 bucket** is created for Jenkins to store build artifacts, with public access blocked.
5. An **IAM Role** is attached to the EC2 instance so Jenkins can access the S3 bucket securely.

---

## Prerequisites

Before you start, you'll need:
- An AWS account with permissions to create EC2, S3, and IAM resources
- [Terraform](https://www.terraform.io/downloads.html) installed on your computer
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) installed and configured
- An existing AWS EC2 Key Pair (for SSH access)
- Your public IP address (find it at [whatismyip.com](https://www.whatismyip.com/))
- A GitHub account (for storing your code and Jenkins pipelines)

---

## Getting Started (Step-by-Step)

1. **Clone this repository:**
   ```bash
   git clone https://github.com/yourusername/jenkins-terraform-project.git
   cd jenkins-terraform-project
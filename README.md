# Terraform AWS Remote Backend with State Locking

## Problem Statement

Terraform uses a state file (`terraform.tfstate`) to track and manage infrastructure.

When working locally, the state file presents several challenges:

* State files may contain sensitive infrastructure information.
* Team members can accidentally overwrite or lose the state file.
* Storing state files in Git repositories is not recommended.
* Multiple engineers running Terraform simultaneously can corrupt state.
* Infrastructure drift becomes difficult to manage when state is inconsistent.

In a collaborative DevOps environment, Terraform requires a centralized and reliable mechanism for state management.

---

## Solution

This project implements a remote Terraform backend on AWS using:

* Amazon S3 for centralized Terraform state storage
* Amazon DynamoDB for state locking
* AWS EC2 as a sample resource managed by Terraform

The solution enables multiple engineers to work against a shared source of truth while preventing concurrent modifications to infrastructure state.

---

## Architecture

```text
                 Terraform
                      │
                      ▼
             Remote Backend
                      │
        ┌─────────────┴─────────────┐
        ▼                           ▼
   S3 Bucket                 DynamoDB Table
(State Storage)             (State Locking)

                      │
                      ▼
                AWS Resources
                   (EC2)
```

---

## How It Works

### Remote State Storage

Instead of storing:

```text
terraform.tfstate
```

on a local machine, Terraform stores state remotely in an S3 bucket.

Benefits:

* Centralized state management
* Shared access for teams
* Improved durability and availability
* Reduced risk of state loss

---

### State Locking

When a Terraform operation is executed:

```bash
terraform apply
```

Terraform acquires a lock in DynamoDB.

This prevents multiple users from modifying infrastructure simultaneously.

Benefits:

* Prevents state corruption
* Avoids conflicting infrastructure changes
* Enables safe team collaboration

---

## Resources Provisioned

* AWS S3 Bucket
* AWS DynamoDB Table
* AWS EC2 Instance

---

## Terraform Concepts Demonstrated

* Infrastructure as Code (IaC)
* Terraform State Management
* Remote Backends
* State Migration
* State Locking
* Infrastructure Drift
* AWS Resource Provisioning

---

## Key Learning Outcomes

Through this project I learned:

* Why Terraform state is critical for infrastructure management
* The risks of storing state locally
* How remote backends solve collaboration challenges
* How DynamoDB prevents concurrent Terraform operations
* Why infrastructure drift occurs when resources are modified outside Terraform
* The backend bootstrapping challenge when creating state storage infrastructure

---

## Commands Used

```bash
terraform init
terraform plan
terraform apply
terraform init -migrate-state
terraform destroy
```

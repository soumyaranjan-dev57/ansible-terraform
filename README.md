# AWS Infrastructure Automation using Terraform and Ansible

A hands-on DevOps project demonstrating Infrastructure as Code (IaC) using Terraform and configuration management using Ansible.

The project provisions four AWS EC2 instances using Terraform and configures three different Linux worker nodes from a centralized Ansible Control Node.

## Project Overview

The infrastructure consists of:

- 1 Ansible Master / Control Node running Ubuntu.
- 3 Ansible Managed Nodes running different Linux distributions.
- Terraform for AWS infrastructure provisioning.
- Ansible for configuration management and automation.
- Nginx installation and service management across all three worker nodes.

**AWS Region:** Asia Pacific (Mumbai) – `ap-south-1`

## Architecture Diagram

```mermaid
flowchart TB
    DEV["Developer / WSL Ubuntu"]
    TF["Terraform CLI"]

    DEV --> TF
    TF -->|"Provision infrastructure"| AWS

    subgraph AWS["AWS Cloud - ap-south-1"]
        direction TB

        subgraph INSTANCES["4 EC2 Instances"]
            MASTER["Ansible Master<br/>Ubuntu Linux"]
            S1["Worker 1<br/>Ubuntu Linux"]
            S2["Worker 2<br/>Red Hat Enterprise Linux"]
            S3["Worker 3<br/>Amazon Linux 2023"]
        end

        MASTER -->|"SSH"| S1
        MASTER -->|"SSH"| S2
        MASTER -->|"SSH"| S3

        S1 --> N1["Nginx Web Server"]
        S2 --> N2["Nginx Web Server"]
        S3 --> N3["Nginx Web Server"]
    end

    subgraph AUTOMATION["Configuration Management"]
        PLAYBOOK["Ansible Playbook<br/>install_nginx.yml"]
    end

    MASTER --- PLAYBOOK
    PLAYBOOK -.->|"Execute tasks through SSH"| S1
    PLAYBOOK -.->|"Execute tasks through SSH"| S2
    PLAYBOOK -.->|"Execute tasks through SSH"| S3

    BROWSER["Web Browser"]
    N1 --> BROWSER
    N2 --> BROWSER
    N3 --> BROWSER

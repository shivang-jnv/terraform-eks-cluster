# Terraform AWS EKS Cluster

Automated AWS infrastructure for a production-ready Kubernetes environment.

## Overview
This project provisions a fully managed EKS cluster with a custom VPC, private networking, and auto-scaling node groups using standard Terraform modules.

## Infrastructure
- **EKS Cluster**: `myapp-eks-cluster` (v1.33)
- **Node Groups**: Managed `t2.small` instances (AL2023)
- **Networking**: Custom VPC with Public/Private subnets across all AZs
- **Gateway**: NAT Gateway for private subnet outbound traffic
- **Add-ons**: CoreDNS, Kube-Proxy, VPC-CNI, Pod Identity Agent

## Tech Stack
- **Terraform** (IaC)
- **AWS** (Cloud Provider)
- **EKS** (Orchestration)

## Usage
1. Initialize Terraform: `terraform init`
2. Plan changes: `terraform plan`
3. Apply infrastructure: `terraform apply`
4. Destroy infrastructure: `terraform destroy`
5. Apply infrastructure without approval: `terraform apply -auto-approve`
6. Update Kubeconfig: `aws eks update-kubeconfig --region ap-south-1 --name myapp-eks-cluster`

## Tags
Environment: `development` | Application: `myapp`

# Azure Landing Zone (ALZ) — Hub & Spoke Terraform IaC

![Terraform](https://img.shields.io/badge/Terraform-1.9%2B-7B42BC?style=for-the-badge&logo=terraform)
![Azure](https://img.shields.io/badge/Azure-Landing_Zone-0078D4?style=for-the-badge&logo=microsoftazure)
![CAF](https://img.shields.io/badge/Framework-Microsoft_CAF-10B981?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

Modular Terraform Infrastructure-as-Code (IaC) implementing the **Microsoft Cloud Adoption Framework (CAF) Azure Landing Zone (ALZ) Hub & Spoke** architecture: Management Groups, Platform Subscriptions (Security, Management, Identity, Connectivity), and Workload Landing Zones (Corp, Online, Local, Sandbox).

## Architecture Overview

```mermaid
flowchart TD
    Root["Tenant Root Group"] --> Platform["Platform Management Group"]
    Root --> LZ["Landing Zones (Corp / Online / Local)"]
    Root --> Sandbox["Sandbox Subscription"]
    Platform --> Security["Security Sub (Sentinel / Defender)"]
    Platform --> Management["Management Sub (Log Analytics / Update Manager)"]
    Platform --> Identity["Identity Sub (Entra ID / AD DS)"]
    Platform --> Connectivity["Connectivity Sub (Hub VNet / Firewall / ExpressRoute / DDoS / DNS)"]
    Connectivity -->|VNet Peering| LZ
    Connectivity -->|VNet Peering| Identity
```

## Repository Structure

```text
alz-hub-spoke-terraform/
├── modules/
│   ├── management-groups/  # Tenant Root, Platform, Landing Zones, Sandbox, Decommissioned
│   ├── connectivity-hub/   # Hub VNet, Azure Firewall, ExpressRoute/VPN, DDoS, Private DNS
│   ├── identity-spoke/     # Identity VNet, AD DS / Entra ID integration, Recovery Services
│   ├── management-sec/     # Log Analytics Workspace, Microsoft Sentinel, Defender for Cloud
│   └── workload-lz/        # Spoke VNets, NSGs/ASGs, UDRs, Key Vault, Storage, Managed Identity
├── environments/
│   ├── dev/terraform.tfvars.example
│   ├── uat/terraform.tfvars.example
│   └── prod/
│       ├── main.tf
│       └── terraform.tfvars.example
├── .gitignore
└── LICENSE
```

## Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```
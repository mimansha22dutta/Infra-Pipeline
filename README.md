# Infrastructure Pipeline

Infrastructure as Code (IaC) repository for provisioning and managing Azure infrastructure using **Terraform** and **Azure DevOps**.

The repository follows a modular design with separate configurations for **Development** and **Production** environments.

---

## Repository Structure

```text
.
├── environments/
│   ├── dev/
│   └── prod/
│
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   ├── azurerm_network_security_group/
│   ├── azurerm_public_ip/
│   ├── azurerm_nic/
│   ├── azurerm_virtual_machine/
│   ├── azurerm_sql_server/
│   ├── azurerm_sql_database/
│   └── azurerm_key_vault/
│
└── azure-pipelines.yml
```

---

## Environments

| Environment | Purpose |
|-------------|---------|
| **dev** | Development and testing infrastructure |
| **prod** | Production infrastructure |

Each environment maintains its own Terraform configuration and variables.

---

## Deployment Pipeline

Infrastructure deployments are automated through **Azure DevOps Pipelines**.

The pipeline performs the following stages:

- Terraform Init
- Terraform Format Validation
- Terraform Validate
- tfsec Security Scan
- Terraform Plan
- Manual Approval
- Terraform Apply *(only from the `main` branch)*

---

## Prerequisites

- Terraform
- Azure CLI
- Azure DevOps
- Azure Service Connection with appropriate permissions

---

## Running Locally

```bash
cd environments/dev

terraform init
terraform fmt
terraform validate
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

Replace `dev` with `prod` when deploying to the production environment.

---

## Best Practices

- Keep modules reusable and environment-agnostic.
- Do not commit secrets or sensitive values.
- Review Terraform plans before deployment.
- All infrastructure changes should be made through Pull Requests.

---

## License

This repository is intended for internal infrastructure management.

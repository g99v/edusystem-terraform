# EduSystem Terraform

Terraform configuration for the EduSystem Azure environment: resource group, VNet and subnets, NSGs, public IP and NAT gateway, application VMs, PostgreSQL Flexible Server, Azure Container Registry, Key Vault, Azure Files, and monitoring.

This public snapshot has been sanitized:

- The Azure subscription ID is not stored in the repository. The pipeline reads it from the logged-in Azure CLI session and exports `ARM_SUBSCRIPTION_ID`.
- The Key Vault administrator object ID is a zero placeholder. Replace it with the object ID of your own user or group.
- SSH access is restricted to the documentation CIDR `203.0.113.10/32`. Replace it with your own admin CIDR.
- The alert email is `alerts@example.com`.

The `edusystem-export` directory contains the imported resource definitions and the `aztfexport` resource mapping. The pipeline validates, plans, and applies from the `main` branch. Configure the `terraform-edusystem-prod` service connection, the `edusystem-infra-prod` environment, and the remote state storage before running it.

# Terraform Azure Infrastructure

A modular Terraform configuration for deploying cloud infrastructure on Microsoft Azure. This project demonstrates infrastructure as code (IaC) best practices using reusable modules.

## Project Structure

```
terraform-azure-infra/
├── modules/                    # Reusable Terraform modules
│   ├── resource-group/        # Azure Resource Group
│   ├── vnet/                  # Virtual Network
│   ├── subnet/                # Subnet resources
│   ├── nsg/                   # Network Security Group
│   ├── nsg-association/       # NSG-to-NIC association
│   ├── public-ip/             # Public IP address
│   ├── nic/                   # Network Interface Card
│   └── vm/                    # Virtual Machine (Linux)
├── environments/              # Environment-specific configurations
│   └── dev/                   # Development environment
│       └── terraform.tfvars   # Dev variables
├── main.tf                    # Root module configuration
├── variables.tf               # Input variables
├── outputs.tf                 # Output values
├── locals.tf                  # Local values
├── providers.tf               # Provider configuration
├── versions.tf                # Terraform and provider versions
└── .gitignore                 # Git ignore patterns
```

## Prerequisites

- Terraform >= 1.5.0
- Azure CLI configured with appropriate credentials
- azurerm provider ~> 3.116

## Usage

### Initialize Terraform

```bash
cd terraform-azure-infra
terraform init
```

### Plan Infrastructure

```bash
# For dev environment
terraform plan -var-file="environments/dev/terraform.tfvars"
```

### Apply Configuration

```bash
# For dev environment
terraform apply -var-file="environments/dev/terraform.tfvars"
```

### Destroy Infrastructure

```bash
# For dev environment
terraform destroy -var-file="environments/dev/terraform.tfvars"
```

## Configuration

Edit `environments/dev/terraform.tfvars` to customize:
- Azure region (location)
- Resource group name
- Virtual network name and address space
- Subnets configuration
- Network security group rules
- VM size and image
- Admin credentials

## Module Details

### Resource Group
Base Azure resource for organizing all other resources.

### Virtual Network & Subnet
Network infrastructure with customizable subnets and address spaces.

### Network Security Group (NSG)
Firewall rules for controlling inbound/outbound traffic.

### NSG Association
Links NSG to network interfaces for security policy enforcement.

### Public IP
Static public IP for VM access.

### Network Interface Card (NIC)
VM network attachment with private and public IP configuration.

### Virtual Machine
Linux VM with Ubuntu 22.04 LTS image.

## Outputs

After applying, retrieve outputs with:

```bash
terraform output
```

Available outputs:
- Resource group name
- Virtual network details
- Subnet IDs
- NSG details
- Public IP address
- NIC information
- VM details

## Security Notes

- **Never commit `terraform.tfvars` with real credentials** - Use `.gitignore` to exclude it
- **Use environment variables** for sensitive data: `TF_VAR_admin_password`
- **Rotate credentials regularly** and use Azure Key Vault for production
- **Review NSG rules** before applying to production

## Contributing

1. Create a new branch for changes
2. Test with `terraform plan`
3. Ensure `terraform validate` passes
4. Commit with meaningful messages

## License

MIT

# tf-azurerm-subnet-module

A production-ready Terraform module that creates an Azure Subnet with a consistent, opinionated naming convention, optional service endpoints, and optional service delegation.

---

## Naming Convention

```
snet-{location_code}-{environment}-{name}
```

| `location`   | `environment` | `name`  | Generated Name              |
|--------------|---------------|---------|-----------------------------|
| `East US 2`  | `dev`         | `app`   | `snet-eus2-dev-app`         |
| `West US 3`  | `prod`        | `db`    | `snet-wus3-prod-db`         |
| `UK South`   | `staging`     | `mgmt`  | `snet-uks-staging-mgmt`     |
| `Canada Central` | `uat`     | `web`   | `snet-cac-uat-web`          |

---

## Usage

### Basic — Dev subnet (no delegation)

```hcl
module "subnet_app" {
  source = "git::https://github.com/your-org/tf-azurerm-subnet-module.git?ref=v1.0.0"

  name                 = "app"
  location             = "East US 2"
  environment          = "dev"
  resource_group_name  = "rg-eus2-dev-networking"
  virtual_network_name = "vnet-eus2-dev-core"
  address_prefixes     = ["10.0.1.0/24"]
}
```

### Production — subnet with service endpoints

```hcl
module "subnet_data" {
  source = "git::https://github.com/your-org/tf-azurerm-subnet-module.git?ref=v1.0.0"

  name                 = "data"
  location             = "West US 3"
  environment          = "prod"
  resource_group_name  = "rg-wus3-prod-networking"
  virtual_network_name = "vnet-wus3-prod-core"
  address_prefixes     = ["10.1.2.0/24"]
  service_endpoints    = ["Microsoft.Storage", "Microsoft.KeyVault"]
}
```

### With service delegation — App Service integration

```hcl
module "subnet_ase" {
  source = "git::https://github.com/your-org/tf-azurerm-subnet-module.git?ref=v1.0.0"

  name                 = "ase"
  location             = "East US 2"
  environment          = "prod"
  resource_group_name  = "rg-eus2-prod-networking"
  virtual_network_name = "vnet-eus2-prod-core"
  address_prefixes     = ["10.2.0.0/23"]

  delegation = {
    name         = "ase-delegation"
    service_name = "Microsoft.Web/serverFarms"
    actions      = ["Microsoft.Network/virtualNetworks/subnets/action"]
  }
}
```

> **Delegation note:** When `delegation` is set, the subnet is dedicated to the specified Azure service. Only one delegation block is supported per subnet. Set `delegation = null` (default) to create a general-purpose subnet.

---

## Inputs

### Required

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Short name suffix. Alphanumeric and hyphens only. Generates the full subnet name. |
| `location` | `string` | Azure region. Must be one of the supported values (see [Supported Locations](#supported-locations)). |
| `environment` | `string` | Deployment environment, e.g. `dev`, `uat`, `staging`, `prod`. Alphanumeric only. |
| `resource_group_name` | `string` | Name of the Resource Group that contains the Virtual Network. |
| `virtual_network_name` | `string` | Name of the Virtual Network in which the Subnet will be created. |
| `address_prefixes` | `list(string)` | One or more CIDR blocks for the Subnet. Example: `["10.0.1.0/24"]`. |

### Optional

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `service_endpoints` | `list(string)` | `[]` | Azure service endpoints to enable. Example: `["Microsoft.Storage", "Microsoft.KeyVault"]`. |
| `delegation` | `object` | `null` | Service delegation block. Set to `null` to disable. See [delegation object](#delegation-object). |

#### Delegation object

```hcl
delegation = {
  name         = string        # Arbitrary delegation name
  service_name = string        # Azure service, e.g. "Microsoft.Web/serverFarms"
  actions      = list(string)  # Required actions for the service
}
```

---

## Outputs

| Name | Description |
|------|-------------|
| `name` | Generated Subnet name. Format: `snet-<location>-<env>-<name>`. |
| `id` | Azure Resource ID of the Subnet. |
| `address_prefixes` | CIDR blocks assigned to the Subnet. |
| `resource` | Full `azurerm_subnet` resource object. |

---

## Supported Locations

| Azure Region | Location Code |
|---|---|
| East US | `eus` |
| East US 2 | `eus2` |
| West US | `wus` |
| West US 2 | `wus2` |
| West US 3 | `wus3` |
| Central US | `cus` |
| North Central US | `ncus` |
| South Central US | `scus` |
| West Central US | `wcus` |
| North Europe | `neu` |
| West Europe | `weu` |
| UK South | `uks` |
| UK West | `ukw` |
| France Central | `frc` |
| Germany West Central | `gwc` |
| Switzerland North | `swn` |
| Norway East | `noe` |
| Sweden Central | `sec` |
| UAE North | `uaen` |
| Australia East | `aue` |
| Australia Southeast | `ause` |
| Japan East | `jpe` |
| Japan West | `jpw` |
| Korea Central | `krc` |
| Southeast Asia | `sea` |
| East Asia | `ea` |
| Central India | `cin` |
| South India | `sin` |
| West India | `win` |
| Jio India West | `jiowin` |
| Brazil South | `brs` |
| Canada Central | `cac` |
| Canada East | `cae` |

---

## Requirements

| Tool | Version |
|------|---------|
| Terraform | `>= 1.2.0, < 2.0.0` |
| AzureRM Provider | `>= 3.0.0, < 5.0.0` |

---

## Versioning

This module follows [Semantic Versioning](https://semver.org/). Pin to a specific tag when consuming in production:

```hcl
source = "git::https://github.com/your-org/tf-azurerm-subnet-module.git?ref=v1.0.0"
```

---

## License

Apache 2.0 — see [LICENSE](LICENSE) for details.

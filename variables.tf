variable "name" {
  description = "Name identifier provided by the developer. Used to generate: snet-<env>-<name>."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9-]+$", var.name)) && length(var.name) > 0
    error_message = "name must contain only letters, numbers, or hyphens and must not be empty."
  }
}

variable "environment" {
  description = "Deployment environment. Example: 'dev', 'uat', 'staging', 'prod'."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9]+$", var.environment)) && length(var.environment) > 0
    error_message = "environment must contain only letters and numbers and must not be empty."
  }
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Virtual Network."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network where the Subnet will be created."
  type        = string
}

variable "address_prefixes" {
  description = "List of CIDR blocks for the Subnet. Example: ['10.0.1.0/24']."
  type        = list(string)
}

variable "service_endpoints" {
  description = "List of Azure service endpoints to enable. Example: ['Microsoft.Storage', 'Microsoft.KeyVault']."
  type        = list(string)
  default     = []
}

variable "delegation" {
  description = "Optional service delegation. Set to null to disable. Requires name, service_name, and actions."
  type = object({
    name         = string
    service_name = string
    actions      = list(string)
  })
  default = null
}

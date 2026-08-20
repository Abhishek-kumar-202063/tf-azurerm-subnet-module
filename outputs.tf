output "name" {
  description = "Generated Subnet name. Format: snet-<location>-<env>-<name>."
  value       = azurerm_subnet.snet.name
}

output "id" {
  description = "Azure Resource ID of the Subnet."
  value       = azurerm_subnet.snet.id
}

output "address_prefixes" {
  description = "CIDR blocks assigned to the Subnet."
  value       = azurerm_subnet.snet.address_prefixes
}

output "resource" {
  description = "Full azurerm_subnet resource object."
  value       = azurerm_subnet.snet
}

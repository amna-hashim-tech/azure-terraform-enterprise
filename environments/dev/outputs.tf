output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "virtual_network_name" {
  description = "Name of the virtual network"
  value       = module.networking.virtual_network_name
}

output "load_balancer_public_ip" {
  description = "Public IP address of the load balancer"
  value       = module.networking.load_balancer_public_ip
}

output "vm_private_ips" {
  description = "Private IP addresses of the VMs"
  value       = module.compute.vm_private_ips
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = module.compute.storage_account_name
}

output "sql_server_name" {
  description = "Name of the SQL Server"
  value       = module.database.sql_server_name
}

output "sql_server_fqdn" {
  description = "Fully qualified domain name of the SQL Server"
  value       = module.database.sql_server_fqdn
}

output "database_name" {
  description = "Name of the database"
  value       = module.database.database_name
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace"
  value       = module.monitoring.log_analytics_workspace_name
}

output "website_url" {
  description = "URL to access the website"
  value       = "http://${module.networking.load_balancer_public_ip}"
}
resource "azurerm_resource_group" "main" {
  name     = "${var.environment}-rg"
  location = var.location

  tags = local.common_tags
}

module "networking" {
  source = "../../modules/networking"

  environment         = var.environment
  location           = var.location
  resource_group_name = azurerm_resource_group.main.name
  
  vnet_address_space           = var.vnet_address_space
  web_subnet_address_prefix    = var.web_subnet_address_prefix
  db_subnet_address_prefix     = var.db_subnet_address_prefix
  public_subnet_address_prefix = var.public_subnet_address_prefix

  tags = local.common_tags
}

module "compute" {
  source = "../../modules/compute"

  environment         = var.environment
  location           = var.location
  resource_group_name = azurerm_resource_group.main.name
  
  web_subnet_id                   = module.networking.web_subnet_id
  load_balancer_backend_pool_id   = module.networking.load_balancer_backend_pool_id
  
  vm_count                = var.vm_count
  vm_size                = var.vm_size
  admin_username         = var.admin_username
  storage_account_tier   = var.storage_account_tier
  storage_replication_type = var.storage_replication_type

  tags = local.common_tags
}

module "database" {
  source = "../../modules/database"

  environment         = var.environment
  location           = var.location
  resource_group_name = azurerm_resource_group.main.name
  
  database_subnet_id    = module.networking.database_subnet_id
  sql_admin_login      = var.sql_admin_login
  database_max_size_gb = var.database_max_size_gb
  database_sku         = var.database_sku

  tags = local.common_tags
}

module "monitoring" {
  source = "../../modules/monitoring"

  environment         = var.environment
  location           = var.location
  resource_group_name = azurerm_resource_group.main.name
  
  vm_ids             = module.compute.vm_ids
  log_retention_days = var.log_retention_days
  alert_email        = var.alert_email

  tags = local.common_tags
}
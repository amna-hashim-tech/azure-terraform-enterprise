resource "random_password" "sql_admin" {
  length  = 16
  special = true
}

resource "azurerm_mssql_server" "main" {
  name                         = "${var.environment}-sql-server-${random_id.sql_server.hex}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_login
  administrator_login_password = random_password.sql_admin.result

  tags = var.tags
}

resource "random_id" "sql_server" {
  byte_length = 8
}

resource "azurerm_mssql_database" "main" {
  name           = "${var.environment}-database"
  server_id      = azurerm_mssql_server.main.id
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  license_type   = "LicenseIncluded"
  max_size_gb    = var.database_max_size_gb
  sku_name       = var.database_sku

  tags = var.tags
}

resource "azurerm_mssql_virtual_network_rule" "main" {
  name      = "${var.environment}-sql-vnet-rule"
  server_id = azurerm_mssql_server.main.id
  subnet_id = var.database_subnet_id
}

resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
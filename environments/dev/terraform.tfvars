environment = "dev"
location    = "East US"

vnet_address_space           = "10.0.0.0/16"
web_subnet_address_prefix    = "10.0.1.0/24"
db_subnet_address_prefix     = "10.0.2.0/24"
public_subnet_address_prefix = "10.0.3.0/24"

vm_count    = 2
vm_size     = "Standard_B1s"
admin_username = "azureuser"

storage_account_tier     = "Standard"
storage_replication_type = "LRS"

sql_admin_login      = "sqladmin"
database_max_size_gb = 2
database_sku         = "Basic"

log_retention_days = 30
alert_email        = "amnahashim.contact@gmail.com"
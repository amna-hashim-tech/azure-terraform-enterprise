resource "random_password" "vm_admin" {
  length  = 16
  special = true
}

resource "azurerm_network_interface" "web" {
  count               = var.vm_count
  name                = "${var.environment}-web-nic-${count.index + 1}"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.web_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.tags
}

resource "azurerm_network_interface_backend_address_pool_association" "web" {
  count                   = var.vm_count
  network_interface_id    = azurerm_network_interface.web[count.index].id
  ip_configuration_name   = "internal"
  backend_address_pool_id = var.load_balancer_backend_pool_id
}

resource "azurerm_linux_virtual_machine" "web" {
  count               = var.vm_count
  name                = "${var.environment}-web-vm-${count.index + 1}"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username

  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.web[count.index].id,
  ]

  admin_password = random_password.vm_admin.result

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  custom_data = base64encode(templatefile("${path.module}/web_server_setup.sh", {
    server_name = "${var.environment}-web-${count.index + 1}"
  }))

  tags = var.tags
}

resource "azurerm_storage_account" "main" {
  name                     = "${var.environment}storage${random_id.storage_account.hex}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type

  tags = var.tags
}

resource "random_id" "storage_account" {
  byte_length = 8
}
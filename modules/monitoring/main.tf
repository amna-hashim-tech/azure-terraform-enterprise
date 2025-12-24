resource "azurerm_log_analytics_workspace" "main" {
  name                = "${var.environment}-log-analytics"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days

  tags = var.tags
}

resource "azurerm_application_insights" "main" {
  name                = "${var.environment}-app-insights"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"

  tags = var.tags
}

resource "azurerm_monitor_action_group" "main" {
  name                = "${var.environment}-action-group"
  resource_group_name = var.resource_group_name
  short_name          = "${substr(var.environment, 0, 12)}"

  email_receiver {
    name          = "admin-email"
    email_address = var.alert_email
  }

  tags = var.tags
}

resource "azurerm_monitor_metric_alert" "cpu_alert" {
  name                = "${var.environment}-high-cpu-alert"
  resource_group_name = var.resource_group_name
  scopes              = var.vm_ids
  description         = "Alert when CPU usage is high"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  tags = var.tags
}

resource "azurerm_monitor_metric_alert" "memory_alert" {
  name                = "${var.environment}-high-memory-alert"
  resource_group_name = var.resource_group_name
  scopes              = var.vm_ids
  description         = "Alert when memory usage is high"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Available Memory Bytes"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 1073741824
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  tags = var.tags
}
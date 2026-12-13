resource "azurerm_ssh_public_key" "res-1" {
  location            = "denmarkeast"
  name                = "edusystem-vm_key"
  public_key          = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMG2CCR6zW/M2fs25ACrHd77u3wHz7o0cJtsW+mVKccj generated-by-azure"
  resource_group_name = "my-rg"
}
resource "azurerm_ssh_public_key" "res-2" {
  location            = "denmarkeast"
  name                = "myVM_key"
  public_key          = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIHwsYUck1Aht1XdzyJbHajMz7C9kd+MnsMxIZaSiCcW generated-by-azure"
  resource_group_name = "my-rg"
}
resource "azurerm_linux_virtual_machine" "res-1" {
  admin_username        = "azureuser"
  location              = "denmarkeast"
  name                  = "edusystem-vm"
  network_interface_ids = [azurerm_network_interface.res-1.id]
  resource_group_name   = "my-rg"
  size                  = "Standard_B1ms"
  additional_capabilities {
  }
  admin_ssh_key {
    public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMG2CCR6zW/M2fs25ACrHd77u3wHz7o0cJtsW+mVKccj generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
  }
  identity {
    type = "SystemAssigned"
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "server"
    version   = "latest"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [source_image_reference]
  }
}
resource "azurerm_container_registry" "res-1" {
  admin_enabled       = true
  location            = "denmarkeast"
  name                = "edusystemacr"
  resource_group_name = "my-rg"
  sku                 = "Basic"

  lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_postgresql_flexible_server" "res-1" {
  delegated_subnet_id           = azurerm_subnet.pg.id
  location                      = "denmarkeast"
  name                          = "edusystem-db"
  public_network_access_enabled = false
  resource_group_name           = "my-rg"
  zone                          = "3"

  lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_monitor_action_group" "res-1" {
  name                = "VMI-ActionGroup-edusystem-vm"
  resource_group_name = "my-rg"
  short_name          = "VMI-edusyste"
  email_receiver {
    email_address           = "alerts@example.com"
    name                    = "Email-alerts@example.com"
    use_common_alert_schema = true
  }
}
resource "azurerm_monitor_metric_alert" "res-1" {
  auto_mitigate       = false
  description         = "VM is unavailable or not responding"
  frequency           = "PT5M"
  name                = "VM Availability - edusystem-vm"
  resource_group_name = "my-rg"
  scopes              = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourcegroups/my-rg/providers/microsoft.compute/virtualmachines/edusystem-vm"]
  action {
    action_group_id = azurerm_monitor_action_group.res-1.id
  }
  criteria {
    aggregation      = "Average"
    metric_name      = "VmAvailabilityMetric"
    metric_namespace = "Microsoft.Compute/virtualMachines"
    operator         = "LessThan"
    threshold        = 1
  }
}
resource "azurerm_network_interface" "res-1" {
  location            = "denmarkeast"
  name                = "edusystem-vm653"
  resource_group_name = "my-rg"
  ip_configuration {
    name                          = "ipconfig1"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.res-1.id
    subnet_id                     = azurerm_subnet.app.id
  }
}
resource "azurerm_network_interface_security_group_association" "res-1" {
  network_interface_id      = azurerm_network_interface.res-1.id
  network_security_group_id = azurerm_network_security_group.res-1.id
}
resource "azurerm_network_security_group" "res-1" {
  location            = "denmarkeast"
  name                = "edusystem-vm-nsg"
  resource_group_name = "my-rg"
}
resource "azurerm_network_security_group" "res-2" {
  location            = "denmarkeast"
  name                = "myVM-nsg"
  resource_group_name = "my-rg"
}
resource "azurerm_private_dns_zone" "res-1" {
  name                = "edusystem-db.private.postgres.database.azure.com"
  resource_group_name = "my-rg"

  lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_private_dns_zone_virtual_network_link" "res-1" {
  name                = "xaxj2zgbwbkx2"
  private_dns_zone_id = azurerm_private_dns_zone.res-1.id
  virtual_network_id  = azurerm_virtual_network.res-1.id
}
resource "azurerm_public_ip" "res-1" {
  allocation_method   = "Static"
  sku                 = "Standard"
  location            = "denmarkeast"
  name                = "edusystem-vm-ip"
  resource_group_name = "my-rg"

  lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_virtual_network" "res-1" {
  address_space       = ["10.0.0.0/24"]
  location            = "denmarkeast"
  name                = "my-rg-vnet-denmarkeast"
  resource_group_name = "my-rg"
}

resource "azurerm_resource_group" "main" {
  name     = "my-rg"
  location = "denmarkeast"

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_subnet" "app" {
  name                            = "app-snet"
  resource_group_name             = "my-rg"
  virtual_network_name            = azurerm_virtual_network.res-1.name
  address_prefixes                = ["10.0.0.0/25"]
  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "pg" {
  name                            = "pg-snet"
  resource_group_name             = "my-rg"
  virtual_network_name            = azurerm_virtual_network.res-1.name
  address_prefixes                = ["10.0.0.128/25"]
  default_outbound_access_enabled = false

  delegation {
    name = "dlg-Microsoft.DBforPostgreSQL-flexibleServers"
    service_delegation {
      name    = "Microsoft.DBforPostgreSQL/flexibleServers"
      actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
}

resource "azurerm_postgresql_flexible_server_database" "edusystem" {
  name      = "edusystem"
  server_id = azurerm_postgresql_flexible_server.res-1.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}

resource "azurerm_network_security_rule" "vm_ssh" {
  name                        = "default-allow-ssh"
  resource_group_name         = "my-rg"
  network_security_group_name = azurerm_network_security_group.res-1.name
  priority                    = 1010
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "203.0.113.10/32"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "vm_http" {
  name                        = "allow-public-access-toWebSite"
  resource_group_name         = "my-rg"
  network_security_group_name = azurerm_network_security_group.res-1.name
  priority                    = 1020
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "vm_https" {
  name                        = "allow-for-cert"
  resource_group_name         = "my-rg"
  network_security_group_name = azurerm_network_security_group.res-1.name
  priority                    = 1030
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "myvm_ssh" {
  name                        = "default-allow-ssh"
  resource_group_name         = "my-rg"
  network_security_group_name = azurerm_network_security_group.res-2.name
  priority                    = 1010
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "203.0.113.10/32"
  destination_address_prefix  = "*"
}

# Key Vault, Ansible control node, and the two application VMs

locals {
  location                  = "denmarkeast"
  admin_username            = "azureuser"
  key_vault_admin_object_id = "00000000-0000-0000-0000-000000000000"

  lb_private_ip      = "10.0.0.4"
  ansible_private_ip = "10.0.0.5"
  app_vm_names       = ["edusystem-app-01", "edusystem-app-02"]
  app_vm_private_ips = ["10.0.0.6", "10.0.0.7"]

  files_storage_account_name = "edusystemfiles"
  files_share_name           = "edusystem-files"
}

data "azurerm_client_config" "current" {}

# Microsoft.KeyVault is registered once at subscription scope by an Owner.
# The deployment service principal is intentionally only scoped to my-rg and
# therefore cannot perform subscription-level provider registration.

resource "azurerm_key_vault" "edusystem" {
  name                          = "edusystem-kv"
  location                      = local.location
  resource_group_name           = azurerm_resource_group.main.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = "standard"
  rbac_authorization_enabled    = true
  purge_protection_enabled      = true
  soft_delete_retention_days    = 7
  public_network_access_enabled = true

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_role_assignment" "key_vault_admin" {
  scope                = azurerm_key_vault.edusystem.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = local.key_vault_admin_object_id
  principal_type       = "User"
}

# The control node only has a private address. It is reached through the
# existing VM as a jump host, and it uses this NAT gateway for outbound access.
resource "azurerm_public_ip" "nat" {
  name                = "edusystem-nat-ip"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_nat_gateway" "main" {
  name                    = "edusystem-nat"
  location                = local.location
  resource_group_name     = azurerm_resource_group.main.name
  sku_name                = "Standard"
  idle_timeout_in_minutes = 4
}

resource "azurerm_nat_gateway_public_ip_association" "main" {
  nat_gateway_id       = azurerm_nat_gateway.main.id
  public_ip_address_id = azurerm_public_ip.nat.id
}

resource "azurerm_subnet_nat_gateway_association" "app" {
  subnet_id      = azurerm_subnet.app.id
  nat_gateway_id = azurerm_nat_gateway.main.id
}

resource "azurerm_network_security_group" "ansible" {
  name                = "edusystem-ansible-nsg"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_network_security_rule" "ansible_ssh" {
  name                        = "allow-ssh-from-jump-host"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.ansible.name
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "${local.lb_private_ip}/32"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_group" "app" {
  name                = "edusystem-app-nsg"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_network_security_rule" "app_ssh" {
  name                        = "allow-ssh-from-ansible"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.app.name
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "${local.ansible_private_ip}/32"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "app_http" {
  name                        = "allow-http-from-load-balancer"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.app.name
  priority                    = 1010
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "${local.lb_private_ip}/32"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "lb_ansible_ssh" {
  name                        = "allow-ssh-from-ansible"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.res-1.name
  priority                    = 1040
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "${local.ansible_private_ip}/32"
  destination_address_prefix  = "*"
}

resource "azurerm_network_interface" "ansible" {
  name                = "edusystem-ansible-nic"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.app.id
    private_ip_address_allocation = "Static"
    private_ip_address            = local.ansible_private_ip
  }
}

resource "azurerm_network_interface_security_group_association" "ansible" {
  network_interface_id      = azurerm_network_interface.ansible.id
  network_security_group_id = azurerm_network_security_group.ansible.id
}

resource "azurerm_linux_virtual_machine" "ansible" {
  name                            = "edusystem-ansible"
  location                        = local.location
  resource_group_name             = azurerm_resource_group.main.name
  size                            = "Standard_B1ms"
  admin_username                  = local.admin_username
  network_interface_ids           = [azurerm_network_interface.ansible.id]
  disable_password_authentication = true

  admin_ssh_key {
    username   = local.admin_username
    public_key = azurerm_ssh_public_key.res-1.public_key
  }

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  source_image_reference {
    publisher = "canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  boot_diagnostics {
  }

  lifecycle {
    ignore_changes = [source_image_reference]
  }
}

resource "azurerm_role_assignment" "ansible_key_vault_secrets_user" {
  scope                = azurerm_key_vault.edusystem.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_virtual_machine.ansible.identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "ansible_reader" {
  scope                = azurerm_resource_group.main.id
  role_definition_name = "Reader"
  principal_id         = azurerm_linux_virtual_machine.ansible.identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_network_interface" "app" {
  count               = length(local.app_vm_names)
  name                = "${local.app_vm_names[count.index]}-nic"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.app.id
    private_ip_address_allocation = "Static"
    private_ip_address            = local.app_vm_private_ips[count.index]
  }
}

resource "azurerm_network_interface_security_group_association" "app" {
  count                     = length(local.app_vm_names)
  network_interface_id      = azurerm_network_interface.app[count.index].id
  network_security_group_id = azurerm_network_security_group.app.id
}

resource "azurerm_linux_virtual_machine" "app" {
  count                           = length(local.app_vm_names)
  name                            = local.app_vm_names[count.index]
  location                        = local.location
  resource_group_name             = azurerm_resource_group.main.name
  size                            = "Standard_B1ms"
  admin_username                  = local.admin_username
  network_interface_ids           = [azurerm_network_interface.app[count.index].id]
  disable_password_authentication = true

  admin_ssh_key {
    username   = local.admin_username
    public_key = azurerm_ssh_public_key.res-1.public_key
  }

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  source_image_reference {
    publisher = "canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  boot_diagnostics {
  }

  lifecycle {
    ignore_changes = [source_image_reference]
  }
}

resource "azurerm_role_assignment" "app_acr_pull" {
  count                = length(local.app_vm_names)
  scope                = azurerm_container_registry.res-1.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_linux_virtual_machine.app[count.index].identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "app_acr_reader" {
  count                = length(local.app_vm_names)
  scope                = azurerm_container_registry.res-1.id
  role_definition_name = "Reader"
  principal_id         = azurerm_linux_virtual_machine.app[count.index].identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

# Shared uploads: Azure Files, reachable only through a private endpoint

resource "azurerm_storage_account" "files" {
  name                            = local.files_storage_account_name
  location                        = local.location
  resource_group_name             = azurerm_resource_group.main.name
  account_kind                    = "StorageV2"
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  access_tier                     = "Hot"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = true
  local_user_enabled              = false
  public_network_access           = "Disabled"

  share_properties {
    retention_policy {
      days = 7
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_share" "files" {
  name               = local.files_share_name
  storage_account_id = azurerm_storage_account.files.id
  quota              = 100
  enabled_protocol   = "SMB"

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_private_dns_zone" "files" {
  name                = "privatelink.file.core.windows.net"
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "files" {
  name                = "edusystem-files-dns-link"
  private_dns_zone_id = azurerm_private_dns_zone.files.id
  virtual_network_id  = azurerm_virtual_network.res-1.id
}

resource "azurerm_private_endpoint" "files" {
  name                = "edusystem-files-pe"
  location            = local.location
  resource_group_name = azurerm_resource_group.main.name
  subnet_id           = azurerm_subnet.app.id

  private_service_connection {
    name                           = "edusystem-files-psc"
    private_connection_resource_id = azurerm_storage_account.files.id
    subresource_names              = ["file"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [azurerm_private_dns_zone.files.id]
  }

  depends_on = [
    azurerm_network_interface.ansible,
    azurerm_network_interface.app,
  ]
}

resource "azurerm_role_assignment" "ansible_storage_key_operator" {
  scope                = azurerm_storage_account.files.id
  role_definition_name = "Storage Account Key Operator Service Role"
  principal_id         = azurerm_linux_virtual_machine.ansible.identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

output "ansible_private_ip" {
  value = local.ansible_private_ip
}

output "app_private_ips" {
  value = local.app_vm_private_ips
}

output "key_vault_uri" {
  value = azurerm_key_vault.edusystem.vault_uri
}

output "files_storage_account_name" {
  value = azurerm_storage_account.files.name
}

output "files_share_name" {
  value = azurerm_storage_share.files.name
}

output "files_unc_path" {
  value = "//${azurerm_storage_account.files.name}.file.core.windows.net/${azurerm_storage_share.files.name}"
}

output "files_private_ip" {
  value = azurerm_private_endpoint.files.private_service_connection[0].private_ip_address
}

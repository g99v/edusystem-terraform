import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Compute/sshPublicKeys/edusystem-vm_key"
  to = azurerm_ssh_public_key.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Compute/sshPublicKeys/myVM_key"
  to = azurerm_ssh_public_key.res-2
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Compute/virtualMachines/edusystem-vm"
  to = azurerm_linux_virtual_machine.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.ContainerRegistry/registries/edusystemacr"
  to = azurerm_container_registry.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.DBforPostgreSQL/flexibleServers/edusystem-db"
  to = azurerm_postgresql_flexible_server.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Insights/actionGroups/VMI-ActionGroup-edusystem-vm"
  to = azurerm_monitor_action_group.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Insights/metricAlerts/VM Availability - edusystem-vm"
  to = azurerm_monitor_metric_alert.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkInterfaces/edusystem-vm653"
  to = azurerm_network_interface.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkInterfaces/edusystem-vm653|/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/edusystem-vm-nsg"
  to = azurerm_network_interface_security_group_association.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/edusystem-vm-nsg"
  to = azurerm_network_security_group.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/myVM-nsg"
  to = azurerm_network_security_group.res-2
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/privateDnsZones/edusystem-db.private.postgres.database.azure.com"
  to = azurerm_private_dns_zone.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/privateDnsZones/edusystem-db.private.postgres.database.azure.com/virtualNetworkLinks/xaxj2zgbwbkx2"
  to = azurerm_private_dns_zone_virtual_network_link.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/publicIPAddresses/edusystem-vm-ip"
  to = azurerm_public_ip.res-1
}
import {
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/virtualNetworks/my-rg-vnet-denmarkeast"
  to = azurerm_virtual_network.res-1
}

import {
  to = azurerm_resource_group.main
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg"
}

import {
  to = azurerm_subnet.app
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/virtualNetworks/my-rg-vnet-denmarkeast/subnets/app-snet"
}

import {
  to = azurerm_subnet.pg
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/virtualNetworks/my-rg-vnet-denmarkeast/subnets/pg-snet"
}

import {
  to = azurerm_postgresql_flexible_server_database.edusystem
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.DBforPostgreSQL/flexibleServers/edusystem-db/databases/edusystem"
}

import {
  to = azurerm_network_security_rule.vm_ssh
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/edusystem-vm-nsg/securityRules/default-allow-ssh"
}

import {
  to = azurerm_network_security_rule.vm_http
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/edusystem-vm-nsg/securityRules/allow-public-access-toWebSite"
}

import {
  to = azurerm_network_security_rule.vm_https
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/edusystem-vm-nsg/securityRules/allow-for-cert"
}

import {
  to = azurerm_network_security_rule.myvm_ssh
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-rg/providers/Microsoft.Network/networkSecurityGroups/myVM-nsg/securityRules/default-allow-ssh"
}

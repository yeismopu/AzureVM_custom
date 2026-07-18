terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0" # O la versión 4.x si ya estás estandarizado ahí
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

# 1. Referencia al Grupo de Recursos principal (Donde se creará la VM y la IP Pública)
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

# 2. Referencia a la Red y Subnet existentes (En su propio RG externo)
data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.vnet_resource_group_name
}

data "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = var.vnet_resource_group_name
}

# 3. IP Pública (Se creará en el RG principal de la VM)
resource "azurerm_public_ip" "pip" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

# 4. Referencia al NSG existente (En su propio RG externo)
data "azurerm_network_security_group" "nsg" {
  name                = var.nsg_name
  resource_group_name = var.nsg_resource_group_name
}

# 5. NIC (Se creará en el RG principal de la VM)
resource "azurerm_network_interface" "nic" {
  name                = var.nic_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal-config"
    subnet_id                     = data.azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip.id
  }
}

# Asociación del NSG a la NIC
resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = data.azurerm_network_security_group.nsg.id
}

# 6. Máquina Virtual (Se creará en el RG principal de la VM)
resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vm_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  size                = var.vm_size
  
  # Autenticación basada en contraseña
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  secure_boot_enabled = false
  vtpm_enabled        = false

  os_disk {
    name                 = var.os_disk_name
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.os_publisher
    offer     = var.os_offer
    sku       = var.os_sku
    version   = "latest"
  }

  identity {
    type = "SystemAssigned"
  }

  boot_diagnostics {
    storage_account_uri = null
  }
}

# 7. Infraestructura de Backup existente (En su propio RG externo)
data "azurerm_recovery_services_vault" "vault" {
  name                = var.recovery_vault_name
  resource_group_name = var.vault_resource_group_name
}

# Referencia a la Política de Backup existente dentro de ese Vault externo
data "azurerm_backup_policy_vm" "policy" {
  name                = var.backup_policy_name
  resource_group_name = var.vault_resource_group_name
  recovery_vault_name = data.azurerm_recovery_services_vault.vault.name
}

# Asignación del Backup (Se gestiona apuntando al RG del Vault)
resource "azurerm_backup_protected_vm" "protected_vm" {
  resource_group_name = var.vault_resource_group_name
  recovery_vault_name = data.azurerm_recovery_services_vault.vault.name
  source_vm_id        = azurerm_linux_virtual_machine.vm.id
  backup_policy_id    = data.azurerm_backup_policy_vm.policy.id
}
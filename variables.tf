# --- Variables de Entorno y Conexión ---
variable "subscription_id" {
  description = "ID de la suscripción de Azure"
  type        = string
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos existente"
  type        = string
}

variable "location" {
  description = "Región de Azure donde se desplegarán los recursos"
  type        = string
  default     = "East US"
}

# --- Variables de Red Existente ---
variable "vnet_name" {
  description = "Nombre de la VNet existente"
  type        = string
}

variable "subnet_name" {
  description = "Nombre de la Subnet existente"
  type        = string
}

# --- Estándar de Nombres para tus Recursos ---
variable "vm_name" {
  description = "Nombre de la Máquina Virtual"
  type        = string
}

variable "nic_name" {
  description = "Nombre de la Tarjeta de Red (NIC)"
  type        = string
}

variable "public_ip_name" {
  description = "Nombre de la IP Pública"
  type        = string
}

variable "nsg_name" {
  description = "Nombre del Network Security Group (NSG)"
  type        = string
}

variable "os_disk_name" {
  description = "Nombre del Disco de Sistema Operativo"
  type        = string
}

variable "vm_size" {
  description = "Tamaño de la VM"
  type        = string
  default     = "Standard_B2s"
}

variable "os_publisher" {
  description = "Publisher de la imagen del SO"
  type        = string
}

variable "os_offer" {
  description = "Oferta de la imagen del SO"
  type        = string
}

variable "os_sku" {
  description = "SKU de la imagen del SO"
  type        = string
}

variable "admin_username" {
  description = "Nombre del usuario administrador de la VM"
  type        = string
  default     = "adminazure"
}

variable "admin_password" {
  description = "Contraseña del usuario administrador de la VM"
  type        = string
  sensitive   = true # Esto evita que la contraseña se muestre en texto plano en la consola
}

variable "recovery_vault_name" {
  description = "Nombre estandarizado para el Recovery Services Vault"
  type        = string
}

variable "backup_policy_name" {
  description = "Nombre estandarizado para la política de Backup"
  type        = string
}

variable "nsg_resource_group_name" {
  type        = string
  description = "Nombre del RG donde está el NSG existente"
}

variable "vnet_resource_group_name" {
  type        = string
  description = "Nombre del RG donde está la VNet existente"
}

variable "vault_resource_group_name" {
  type        = string
  description = "Nombre del RG donde está el Recovery Services Vault existente"
}
variable "resource_group_name" {
  description = "The name of the resource group in which to create the Function App."
  type        = string
}

variable "location" {
  description = "The location/region where the Function App should be created."
  type        = string
}

variable "name" {
  description = "The name of the Function App."
  type        = string
}

variable "service_plan_id" {
  description = "The ID of the Service Plan within which to create the Function App."
  type        = string
}

variable "app_settings" {
  description = "A map of key-value pairs for App Settings and custom values."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "storage_account_name" {
  description = "The name of the storage account to be created."
  type        = string
}

variable "storage_account_tier" {
  description = "Defines the Tier to use for this storage account."
  type        = string
  default     = "Standard"
}

variable "storage_account_replication_type" {
  description = "Defines the type of replication to use for this storage account."
  type        = string
  default     = "LRS"
}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "random_id" "server" {
  byte_length = 4
}

resource "azurerm_resource_group" "example" {
  name     = "example-rg-${random_id.server.hex}"
  location = "West Europe"
}

resource "azurerm_service_plan" "example" {
  name                = "example-asp-${random_id.server.hex}"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  os_type             = "Windows"
  sku_name            = "Y1"
}

module "function_app" {
  source = "../../"

  name                 = "example-func-${random_id.server.hex}"
  resource_group_name  = azurerm_resource_group.example.name
  location             = azurerm_resource_group.example.location
  service_plan_id      = azurerm_service_plan.example.id
  storage_account_name = "examplestor${random_id.server.hex}"

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME" = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }

  tags = {
    environment = "dev"
  }
}

output "function_app_default_hostname" {
  value = module.function_app.default_hostname
}

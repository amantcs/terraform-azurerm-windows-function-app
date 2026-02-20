# Terraform Module for Azure Windows Function App

This module provisions a Windows Function App along with a Storage Account in Azure.

## Usage

```hcl
module "function_app" {
  source = "./modules/windows-function-app" # Adjust path as necessary

  name                 = "example-function-app"
  resource_group_name  = "example-resources"
  location             = "West Europe"
  service_plan_id      = "/subscriptions/.../resourceGroups/.../providers/Microsoft.Web/serverfarms/example-app-service-plan"
  storage_account_name = "examplestor"

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME" = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }

  tags = {
    environment = "dev"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `resource_group_name` | The name of the resource group in which to create the Function App. | `string` | n/a | yes |
| `location` | The location/region where the Function App should be created. | `string` | n/a | yes |
| `name` | The name of the Function App. | `string` | n/a | yes |
| `service_plan_id` | The ID of the Service Plan within which to create the Function App. | `string` | n/a | yes |
| `storage_account_name` | The name of the storage account to be created. | `string` | n/a | yes |
| `app_settings` | A map of key-value pairs for App Settings and custom values. | `map(string)` | `{}` | no |
| `tags` | A mapping of tags to assign to the resource. | `map(string)` | `{}` | no |
| `storage_account_tier` | Defines the Tier to use for this storage account. | `string` | `"Standard"` | no |
| `storage_account_replication_type` | Defines the type of replication to use for this storage account. | `string` | `"LRS"` | no |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Windows Function App. |
| `default_hostname` | The default hostname of the Windows Function App. |
| `identity` | The identity block of the Windows Function App. |
| `storage_account_id` | The ID of the storage account created for the function app. |

## Examples

*   [Existing App Service Plan](examples/existing-plan)

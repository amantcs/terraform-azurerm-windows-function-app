output "id" {
  description = "The ID of the Windows Function App."
  value       = azurerm_windows_function_app.this.id
}

output "default_hostname" {
  description = "The default hostname of the Windows Function App."
  value       = azurerm_windows_function_app.this.default_hostname
}

output "identity" {
  description = "The identity block of the Windows Function App."
  value       = azurerm_windows_function_app.this.identity
}

output "storage_account_id" {
  description = "The ID of the storage account created for the function app."
  value       = azurerm_storage_account.this.id
}

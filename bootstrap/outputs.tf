output "client_id" { value = azuread_application.github.client_id }
output "tenant_id" { value = var.tenant_id }
output "subscription_id" { value = var.subscription_id }
output "state_resource_group" { value = azurerm_resource_group.state.name }
output "state_storage_account" { value = azurerm_storage_account.state.name }

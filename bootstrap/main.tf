resource "azurerm_resource_group" "state" {
  name = "rg-terraform-state"
  location = var.location
}

resource "azurerm_storage_account" "state" {
  name = "tfstateazuretomcat"
  resource_group_name = azurerm_resource_group.state.name
  location = azurerm_resource_group.state.location
  account_tier = "Standard"
  account_replication_type = "LRS"
  min_tls_version = "TLS1_2"
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "state" {
  name = "tfstate"
  storage_account_id = azurerm_storage_account.state.id
  container_access_type = "private"
}

resource "azuread_application" "github" {
  display_name = "app-github-terraform-azure"
}

resource "azuread_service_principal" "github" {
  client_id = azuread_application.github.client_id
}

resource "azurerm_role_assignment" "subscription_contributor" {
  scope = "/subscriptions/${var.subscription_id}"
  role_definition_name = "Contributor"
  principal_id = azuread_service_principal.github.object_id
}

resource "azurerm_role_assignment" "state_blob" {
  scope = azurerm_storage_account.state.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id = azuread_service_principal.github.object_id
}

resource "azuread_application_federated_identity_credential" "github_main" {
  application_id = azuread_application.github.id
  display_name = "github-main"
  audiences = ["api://AzureADTokenExchange"]
  issuer = "https://token.actions.githubusercontent.com"
  subject = "repo:${var.github_repo}:ref:refs/heads/main"
}

resource "azuread_application_federated_identity_credential" "github_dev_environment" {
  application_id = azuread_application.github.id
  display_name = "github-dev-environment"
  audiences = ["api://AzureADTokenExchange"]
  issuer = "https://token.actions.githubusercontent.com"
  subject = "repo:Muralimano-Jayakumar@76448459/terraform-azure@1491439777:environment:dev"
}

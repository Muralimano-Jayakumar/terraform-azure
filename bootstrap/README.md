# One-time bootstrap

Run this locally after installing Terraform and authenticating with Azure CLI:

```powershell
terraform init
terraform apply -var="subscription_id=68029ac5-151c-46b5-b762-7a2771c38366" -var="tenant_id=defa0853-3a55-463a-89cc-b550b91cc4bf"
```

Use the outputs to configure GitHub repository variables:

- AZURE_CLIENT_ID
- AZURE_TENANT_ID
- AZURE_SUBSCRIPTION_ID
- AZURE_APP_NAME
- TFSTATE_RESOURCE_GROUP
- TFSTATE_STORAGE_ACCOUNT

The bootstrap creates the resource group, storage account/container, user-assigned identity, subscription Contributor role, storage data role, and GitHub OIDC federated credential.

output "acr_identity_id" {
    value = azurerm_user_assigned_identity.acr_identity.id
    sensitive = true
}

output "acr_identity_client_id" {
    value = azurerm_user_assigned_identity.acr_identity.client_id
    sensitive = true
}

output "kv_id" {
    value = azurerm_key_vault.dev.id
    sensitive = true
}

output "kv_name" {
    value = azurerm_key_vault.dev.name
    sensitive = true
}

output "key_id" {
    value = azurerm_key_vault_key.generated.id
    sensitive = true
}
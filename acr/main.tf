resource "azurerm_container_registry" "acr" {
  name                          = var.container_registry_name
  resource_group_name           = var.rg_name
  location                      = var.location
  sku                           = var.sku
  admin_enabled                 = false
  public_network_access_enabled = true

  identity {
    type = "UserAssigned"
    identity_ids = [
      var.user_identity
    ]
  }

  encryption {
    key_vault_key_id   = var.key_id
    identity_client_id = var.acr_client_id
  }
}
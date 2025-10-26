resource "azurerm_resource_group" "my_rg" {
  name     = var.resource_group
  location = var.location
}

module "acr" {
  source                  = "./acr"
  container_registry_name = "ReleaseACR3454"
  sku                     = "Premium"
  location                = var.location
  rg_name                 = azurerm_resource_group.my_rg.name
  user_identity           = module.hub.acr_identity_id
  kv_id                   = module.hub.kv_id
  kv_name                 = module.hub.kv_name
  key_id                  = module.hub.key_id
  acr_client_id           = module.hub.acr_identity_client_id

  depends_on = [azurerm_resource_group.my_rg]
}

module "hub" {
  source         = "./shared_services"
  rg_name        = azurerm_resource_group.my_rg.name
  identity_name  = "key-vault-identity"
  location       = var.location
  key_vault_name = "relGroupKv4341"
  key_name       = "relKv4341"

  depends_on = [azurerm_resource_group.my_rg]
}

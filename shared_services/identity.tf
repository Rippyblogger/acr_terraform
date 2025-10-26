resource "azurerm_user_assigned_identity" "acr_identity" {
  location            = var.location
  name                = var.identity_name
  resource_group_name = var.rg_name
}
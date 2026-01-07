data "azurerm_key_vault_secret" "secrets" {
  for_each = var.sql_server_child
  name         = each.value.secret_name
  key_vault_id = "/subscriptions/acd9510d-7e29-433d-8504-d10d34dba654/resourceGroups/rg-mahesh-11/providers/Microsoft.KeyVault/vaults/${each.value.key_vault_name}"

}
data "azurerm_network_interface" "my_nic" {
  for_each            = var.vms
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault_secret" "secrets" {
  for_each = var.vms
  name         = each.value.secret_name
  key_vault_id = "/subscriptions/acd9510d-7e29-433d-8504-d10d34dba654/resourceGroups/rg-mahesh-11/providers/Microsoft.KeyVault/vaults/${each.value.key_vault_name}"

}



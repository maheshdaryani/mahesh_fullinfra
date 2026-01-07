# resource "azurerm_bastion_host" "bastion_host" {
#   for_each = var.bastion_child
#   name                = each.value.name
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name

#   ip_configuration {
#     name                 = each.value.name
#     subnet_id            = data.azurerm_subnet.subnet[each.key].id
#     public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
#   }
# }
resource "azurerm_bastion_host" "bastion_host" {
  for_each = var.bastion_child

  name                = "bastion-${each.key}"
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                 = "bastion-ipconfig"
    subnet_id            = each.value.subnet_id
    public_ip_address_id = each.value.pip_id
  }
}

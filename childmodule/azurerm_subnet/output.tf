output "subnet_ids" {
  value = {
    for k, s in azurerm_subnet.my_subnet : k => s.id
  }
}

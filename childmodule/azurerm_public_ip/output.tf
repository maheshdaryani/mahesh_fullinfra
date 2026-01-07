output "pip_ids" {
  value = {
    for k, p in azurerm_public_ip.my_pip : k => p.id
  }
}

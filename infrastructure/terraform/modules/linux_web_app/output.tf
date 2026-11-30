output "id" {
  value = azurerm_linux_web_app.webapp_linux.id
}

output "outbound_ip_address_list" {
  value = azurerm_linux_web_app.webapp_linux.outbound_ip_address_list
}

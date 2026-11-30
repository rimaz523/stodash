module "stodash_sql_server" {
  source   = "./modules/sql_server"
  for_each = var.sql_servers

  name                        = each.key
  resource_group_name         = module.stodash_resource_group["data"].name
  location                    = module.stodash_resource_group["data"].location
  environment                 = var.environment
  project                     = var.project
  sku                         = each.value.sku
  admin_login_name            = data.azurerm_key_vault_secret.sql_server_admin_login_name.value
  admin_login_password        = data.azurerm_key_vault_secret.sql_server_admin_login_password.value
  ms_entra_login_username     = each.value.ms_entra_login_username
  ms_entra_login_object_id    = each.value.ms_entra_login_object_id
  whitelist_ip_addresses_list = module.stodash_linux_webapp["api"].outbound_ip_address_list

  depends_on = [
    module.stodash_resource_group["data"].id,
    module.stodash_linux_webapp["api"].id,
    data.azurerm_key_vault_secret.sql_server_admin_login_name,
    data.azurerm_key_vault_secret.sql_server_admin_login_password
  ]
}


//TODO : pass the kv secrets for username and password

data "azurerm_key_vault_secret" "sql_server_admin_login_name" {
  name         = "Persistence--SqlServerAdminLoginName"
  key_vault_id = module.stodash_key_vault["app"].id

  depends_on = [
    module.stodash_key_vault["app"].id
  ]
}

data "azurerm_key_vault_secret" "sql_server_admin_login_password" {
  name         = "Persistence--SqlServerAdminLoginPassword"
  key_vault_id = module.stodash_key_vault["app"].id

  depends_on = [
    module.stodash_key_vault["app"].id
  ]
}

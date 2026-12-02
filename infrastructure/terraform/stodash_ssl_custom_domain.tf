module "stodash_ssl_custom_domain" {
  source   = "./modules/app_service_custom_hostname_binding"
  for_each = var.web_app_ssl_domains

  custom_domain      = each.key
  web_app_name       = module.stodash_linux_webapp[each.value.web_app_key].name
  app_resource_group = module.stodash_resource_group["app"].name
  ssl_state          = each.value.ssl_state
  certificate_id     = ""

  depends_on = [
    module.stodash_linux_webapp["api"].id
  ]
}

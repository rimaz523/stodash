module "stodash_linux_webapp" {
  source   = "./modules/linux_web_app"
  for_each = var.linux_webapps

  resource_group_name = module.stodash_resource_group["app"].name
  location            = module.stodash_resource_group["app"].location
  environment         = var.environment
  project             = var.project
  name                = each.key
  stack               = each.value.stack
  stack_version       = each.value.stack_version
  always_on           = each.value.always_on
  enable_websockets   = each.value.enable_websockets
  key_vault_id        = module.stodash_key_vault["app"].id
  kv_access_required  = each.value.kv_access_required

  depends_on = [
    module.stodash_resource_group["app"].id,
    module.stodash_key_vault["app"].id
  ]
}

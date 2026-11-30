module "stodash_key_vault" {
  source   = "./modules/key_vault"
  for_each = var.key_vaults

  name                = each.key
  resource_group_name = module.stodash_resource_group["data"].name
  location            = module.stodash_resource_group["data"].location
  environment         = var.environment
  project             = var.project
  sku                 = each.value.sku
  tenant_id           = each.value.tenant_id

  depends_on = [
    module.stodash_resource_group["data"].id
  ]
}

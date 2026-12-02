module "cloudflare_add_dns" {
  source   = "./modules/cloudflare/cloudflare_dns_record"
  for_each = var.cloudflare_dns_records

  cloudflare_zone_id = var.cloudflare_zone_id
  name               = each.key
  record_type        = each.value.type
  content            = each.value.content
  ttl                = each.value.ttl
  proxied            = each.value.proxied
  is_private_routing = each.value.is_private_routing
}

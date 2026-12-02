resource "cloudflare_dns_record" "dns_record" {
  zone_id = var.cloudflare_zone_id
  name    = var.name
  ttl     = var.ttl
  type    = var.record_type
  content = var.content
  proxied = var.proxied
}

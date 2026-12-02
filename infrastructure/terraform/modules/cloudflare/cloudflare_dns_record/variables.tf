variable "name" {
  description = "Name of the DNS record."
  type        = string
}

variable "record_type" {
  description = "Type of the DNS record."
  type        = string
}

variable "content" {
  description = "Content for the DNS record."
  type        = string
}

variable "is_private_routing" {
  description = "Whether the DNS record is for private routing."
  type        = bool
}

variable "proxied" {
  description = "Whether the DNS record is proxied."
  type        = bool
}

variable "cloudflare_zone_id" {
  description = "Cloudflare zone ID for the DNS record."
  type        = string
}

variable "ttl" {
  description = "TTL for the DNS record."
  type        = number
}

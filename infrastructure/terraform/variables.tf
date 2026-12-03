variable "project" {
  default     = "stodash"
  description = "Name of the project."
}

variable "environment" {
  default     = "dev"
  description = "The deployed environment."
}

variable "subscription_id" {
  default     = "#{subscription_id}#"
  description = "The azure subscription id."
}

variable "resource_groups" {
  description = "create resource groups in the project's environment"
  type = map(object({
    location = string
  }))
  default = {
    "app" = {
      location = "australiaeast"
    }
    "data" = {
      location = "australiaeast"
    }
  }
}

variable "linux_webapps" {
  description = "A map of linux web apps to create."
  type = map(object({
    stack              = string
    stack_version      = string
    always_on          = bool
    enable_websockets  = bool
    kv_access_required = bool
  }))
  default = {
    "react" = {
      stack              = "node"
      stack_version      = "26"
      always_on          = true
      enable_websockets  = false
      kv_access_required = false
    },
    "api" = {
      stack              = "dotnet"
      stack_version      = "10.0"
      always_on          = true
      enable_websockets  = true
      kv_access_required = true
    }
  }
}

variable "web_app_ssl_domains" {
  description = "Custom domain and ssl bindings for the hosted web apps"
  type = map(object({
    web_app_key = string
    ssl_state   = string
  }))
  default = {
    "stodash.com" = {
      web_app_key = "react"
      ssl_state   = "SniEnabled"
    },
    "api.stodash.com" = {
      web_app_key = "api"
      ssl_state   = "SniEnabled"
    }
  }
}

variable "key_vaults" {
  description = "create key vault resources"
  type = map(object({
    tenant_id = string
    sku       = string
  }))
  default = {
    "app" = {
      tenant_id = "#{tenant_id}#"
      sku       = "standard"
    }
  }
}

variable "sql_servers" {
  description = "create SQL servers"
  type = map(object({
    sku                      = string
    ms_entra_login_username  = string
    ms_entra_login_object_id = string
  }))
  default = {
    # To list all sql skus for region in your cli : az sql db list-editions -l australiaeast -o table
    "app" = {
      sku                      = "Basic"
      ms_entra_login_username  = "rimazmohommed523_gmail.com#EXT#@rimazmohommed523gmail.onmicrosoft.com"
      ms_entra_login_object_id = "3207c7da-5eed-46eb-abd3-1deb49b95e1e"
    }
  }
}

variable "cloudflare_api_token" {
  description = "Cloudflare API token for managing DNS records. Set via TF_VAR_cloudflare_api_token (pipeline) or dev.tfvars (local)."
  type        = string
  sensitive   = true
}

variable "cloudflare_zone_id" {
  description = "Cloudflare Zone ID for the domain."
  type        = string
  default     = "#{cloudflare_zone_id}#"
}

variable "cloudflare_dns_records" {
  description = "A map of DNS records to create in Cloudflare."
  type = map(object({
    type               = string
    content            = string
    ttl                = number
    proxied            = bool
    is_private_routing = bool
  }))
  default = {
    "stodash.com" = {
      type               = "A"
      content            = "20.211.64.11"
      ttl                = 1
      proxied            = true
      is_private_routing = true
    },
    "asuid.stodash.com" = {
      type               = "TXT"
      content            = "4478094BBCDBF22B783EB860D4662C91078573D61C55EE486B9D1D6D15FE072A"
      ttl                = 120
      proxied            = false
      is_private_routing = true
    },
    "api" = {
      type               = "CNAME"
      content            = "stodash-dev-dotnet-api.azurewebsites.net"
      ttl                = 1
      proxied            = true
      is_private_routing = true
    },
    "asuid.api" = {
      type               = "TXT"
      content            = "4478094BBCDBF22B783EB860D4662C91078573D61C55EE486B9D1D6D15FE072A"
      ttl                = 120
      proxied            = false
      is_private_routing = true
    }
  }
}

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

variable "project" {
  description = "Name of the project."
  type        = string
}

variable "environment" {
  description = "The deployed environment."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group where the web app should reside in."
  type        = string
}

variable "location" {
  description = "Location of the web app."
  type        = string
}

variable "name" {
  description = "Name of the app."
  type        = string
}

variable "stack" {
  description = "The stack to run the app on."
  type        = string
}

variable "stack_version" {
  description = "Version of the stack."
  type        = string
}

variable "always_on" {
  description = "Is the app always on?."
  type        = bool
}

variable "enable_websockets" {
  description = "Whether to enable websockets for the app."
  type        = bool
}

variable "key_vault_id" {
  description = "The id of the key vault to use for the app."
  type        = string
}

variable "kv_access_required" {
  description = "Whether the app requires access to the key vault."
  type        = bool
}

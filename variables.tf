variable "network_manager_ipam_pool_static_cidrs" {
  description = <<EOT
Map of network_manager_ipam_pool_static_cidrs, attributes below
Required:
    - ipam_pool_id
    - name
Optional:
    - address_prefixes
    - number_of_ip_addresses_to_allocate
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    ipam_pool_id                       = string
    name                               = string
    address_prefixes                   = optional(list(string))
    number_of_ip_addresses_to_allocate = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pool_static_cidrs : (
        can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.name))
      )
    ])
    error_message = "`name` must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


resource "azurerm_network_manager_ipam_pool_static_cidr" "network_manager_ipam_pool_static_cidrs" {
  for_each = var.network_manager_ipam_pool_static_cidrs

  ipam_pool_id                       = each.value.ipam_pool_id
  name                               = each.value.name
  address_prefixes                   = each.value.address_prefixes
  number_of_ip_addresses_to_allocate = each.value.number_of_ip_addresses_to_allocate

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}


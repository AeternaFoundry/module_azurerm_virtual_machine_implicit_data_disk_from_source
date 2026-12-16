variable "virtual_machine_implicit_data_disk_from_sources" {
  description = <<EOT
Map of virtual_machine_implicit_data_disk_from_sources, attributes below
Required:
    - create_option
    - disk_size_gb
    - lun
    - name
    - source_resource_id
    - virtual_machine_id
Optional:
    - caching
    - write_accelerator_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    create_option             = string
    disk_size_gb              = number
    lun                       = number
    name                      = string
    source_resource_id        = string
    virtual_machine_id        = string
    caching                   = optional(string)
    write_accelerator_enabled = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        v.lun >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        contains(["Copy"], v.create_option)
      )
    ])
    error_message = "must be one of: \"Copy\""
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        v.disk_size_gb >= 1 && v.disk_size_gb <= 1023
      )
    ])
    error_message = "must be between 1 and 1023"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.source_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.source_resource_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_implicit_data_disk_from_sources : (
        v.caching == null || (contains(["ReadOnly", "ReadWrite"], v.caching))
      )
    ])
    error_message = "must be one of: \"ReadOnly\", \"ReadWrite\""
  }
}


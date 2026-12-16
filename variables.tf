variable "cosmosdb_postgresql_node_configurations" {
  description = <<EOT
Map of cosmosdb_postgresql_node_configurations, attributes below
Required:
    - cluster_id
    - name
    - value
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_id = string
    name       = string
    value      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_postgresql_node_configurations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_postgresql_node_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_postgresql_node_configurations : (
        length(v.value) > 0
      )
    ])
    error_message = "must not be empty"
  }
}


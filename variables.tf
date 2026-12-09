variable "active_directory_domain_service_replica_sets" {
  description = <<EOT
Map of active_directory_domain_service_replica_sets, attributes below
Required:
    - domain_service_id
    - location
    - subnet_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    domain_service_id = string
    location          = string
    subnet_id         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


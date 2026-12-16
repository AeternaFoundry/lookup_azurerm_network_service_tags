variable "network_service_tags_lookup" {
  description = <<EOT
Map of network_service_tags_lookup, attributes below
Required:
    - location
    - service
Optional:
    - location_filter
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location        = string
    service         = string
    location_filter = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_service_tags_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}


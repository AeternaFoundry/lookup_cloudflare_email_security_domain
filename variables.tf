variable "email_security_domain_lookup" {
  description = <<EOT
Map of email_security_domain_lookup, attributes below
Required:
    - account_id
Optional:
    - domain_id
    - filter
EOT

  type = map(object({
    account_id = string
    domain_id  = optional(string)
    filter = optional(object({
      active_delivery_mode  = optional(string)
      allowed_delivery_mode = optional(string)
      direction             = optional(string)
      domain                = optional(list(string))
      integration_id        = optional(string)
      order                 = optional(string)
      search                = optional(string)
      status                = optional(string)
    }))
  }))
}


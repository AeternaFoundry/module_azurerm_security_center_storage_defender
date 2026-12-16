variable "security_center_storage_defenders" {
  description = <<EOT
Map of security_center_storage_defenders, attributes below
Required:
    - storage_account_id
Optional:
    - malware_scanning_on_upload_cap_gb_per_month
    - malware_scanning_on_upload_enabled
    - override_subscription_settings_enabled
    - scan_results_event_grid_topic_id
    - sensitive_data_discovery_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    storage_account_id                          = string
    malware_scanning_on_upload_cap_gb_per_month = optional(number)
    malware_scanning_on_upload_enabled          = optional(bool)
    override_subscription_settings_enabled      = optional(bool)
    scan_results_event_grid_topic_id            = optional(string)
    sensitive_data_discovery_enabled            = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.security_center_storage_defenders : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_storage_defenders : (
        v.malware_scanning_on_upload_cap_gb_per_month == null || ((v.malware_scanning_on_upload_cap_gb_per_month >= 1) || (contains([-1], v.malware_scanning_on_upload_cap_gb_per_month)))
      )
    ])
    error_message = "any of: must be at least 1; must be one of: -1"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


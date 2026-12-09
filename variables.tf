variable "machine_learning_datastore_blobstorages" {
  description = <<EOT
Map of machine_learning_datastore_blobstorages, attributes below
Required:
    - name
    - storage_container_id
    - workspace_id
Optional:
    - account_key
    - account_key_key_vault_id (with account_key_key_vault_secret_name, reads account_key from Key Vault instead)
    - account_key_key_vault_secret_name (with account_key_key_vault_id, reads account_key from Key Vault instead)
    - description
    - is_default
    - service_data_auth_identity
    - shared_access_signature
    - shared_access_signature_key_vault_id (with shared_access_signature_key_vault_secret_name, reads shared_access_signature from Key Vault instead)
    - shared_access_signature_key_vault_secret_name (with shared_access_signature_key_vault_id, reads shared_access_signature from Key Vault instead)
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                          = string
    storage_container_id                          = string
    workspace_id                                  = string
    account_key                                   = optional(string)
    account_key_key_vault_id                      = optional(string)
    account_key_key_vault_secret_name             = optional(string)
    description                                   = optional(string)
    is_default                                    = optional(bool)
    service_data_auth_identity                    = optional(string)
    shared_access_signature                       = optional(string)
    shared_access_signature_key_vault_id          = optional(string)
    shared_access_signature_key_vault_secret_name = optional(string)
    tags                                          = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_blobstorages : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9\\-_]{0,254}$", v.name))
      )
    ])
    error_message = "[from validate.DataStoreName: must match ^[a-zA-Z0-9][a-zA-Z0-9\\-_]{0,254}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_blobstorages : (
        v.service_data_auth_identity == null || (contains(["None", "WorkspaceSystemAssignedIdentity", "WorkspaceUserAssignedIdentity"], v.service_data_auth_identity))
      )
    ])
    error_message = "must be one of: None, WorkspaceSystemAssignedIdentity, WorkspaceUserAssignedIdentity"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_blobstorages : (
        v.account_key == null || (length(v.account_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_blobstorages : (
        v.shared_access_signature == null || (length(v.shared_access_signature) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_datastore_blobstorages : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 8 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


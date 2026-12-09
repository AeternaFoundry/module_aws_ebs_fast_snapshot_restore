variable "ebs_fast_snapshot_restores" {
  description = <<EOT
Map of ebs_fast_snapshot_restores, attributes below
Required:
    - availability_zone
    - snapshot_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    availability_zone = string
    snapshot_id       = string
    region            = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}


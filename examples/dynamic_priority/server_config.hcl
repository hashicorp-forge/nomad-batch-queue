# Copyright IBM Corp. 2026
# SPDX-License-Identifier: MPL-2.0

server {
  enabled = true
  default_scheduler_config {
    batch_queue {
      type         = "dynamic_priority"
      tenant_type  = "metadata"
      metadata_key = "id"
      config {
        calc_interval = "1m"
        max_age       = "10m"
        half_life     = "12h"
        max_size      = 10000
        age_weight    = 10
        usage_weight  = 10
        size_weight   = 10
      }
    }
  }
}

#  Copyright (c) Juniper Networks, Inc., 2025-2025.
#  All rights reserved.
#  SPDX-License-Identifier: MIT

resource "apstra_datacenter_configlet" "a" {
  name         = var.name
  blueprint_id = var.blueprint_id
  condition    = "role in [\"leaf\", \"access\"]"
  generators = [
    {
      config_style  = "junos"
      section       = "interface_level_hierarchical"
      section_condition = "\"forceup\" in tags"
      template_text = <<-EOT
      ether-options {
        802.3ad {
          lacp {
            force-up;
          }
        }
      }
      EOT
    },
  ]
}

# One Slack app per manifest in slack/. The app IDs come from OpenBao, keyed by file name.
data "vault_generic_secret" "slack_app_ids" {
  path = "config/slack/agents"
}

locals {
  slack_app_ids   = nonsensitive(data.vault_generic_secret.slack_app_ids.data)
  slack_manifests = { for file in fileset(path.module, "slack/*.json") : trimsuffix(basename(file), ".json") => jsondecode(file(file)) }
}

import {
  for_each = local.slack_app_ids
  to       = slackapp_application.this[each.key]
  id       = each.value
}

resource "slackapp_application" "this" {
  for_each = local.slack_manifests

  manifest = jsonencode(each.value)

  lifecycle {
    prevent_destroy = true

    precondition {
      condition     = contains(keys(local.slack_app_ids), each.key)
      error_message = "${each.key} has no app ID in OpenBao. Create the app in Slack first: an app created here would leave its credentials in state."
    }
  }
}

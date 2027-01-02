# One Slack app per manifest in slack/. The app IDs come from OpenBao, keyed by the file name without .json.
data "vault_generic_secret" "slack_app_ids" {
  path = "config/slack/agents"
}

locals {
  slack_app_ids = nonsensitive(data.vault_generic_secret.slack_app_ids.data)
  slack_manifests = {
    for name in fileset("${path.module}/slack", "*.json") :
    trimsuffix(name, ".json") => jsondecode(file("${path.module}/slack/${name}"))
  }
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

    # OpenTofu skips an import with an empty ID and would create the app.
    precondition {
      condition     = lookup(local.slack_app_ids, each.key, "") != ""
      error_message = "${each.key} has no app ID in OpenBao. Create the app in Slack first: an app created here would leave its credentials in state."
    }
  }
}

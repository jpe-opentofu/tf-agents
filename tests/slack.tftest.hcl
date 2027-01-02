mock_provider "slackapp" {}

mock_provider "vault" {}

run "muse_works_only_where_it_is_invited" {
  command = plan

  module {
    source = "./tests/fixtures/noop"
  }

  assert {
    condition = jsondecode(file("${path.module}/../../../slack/muse.json")).oauth_config.scopes == {
      bot = ["app_mentions:read", "channels:history", "chat:write", "groups:history", "groups:read"]
    }
    error_message = "Muse has exactly these bot rights and no user rights. Reaction rights reach public channels without an invitation."
  }
}

# The mocked provider cannot import, so these runs have no app ID.
run "an_app_without_an_id_is_refused" {
  command = plan

  override_data {
    target = data.vault_generic_secret.slack_app_ids
    values = { data = {} }
  }

  expect_failures = [slackapp_application.this]
}

run "an_app_with_an_empty_id_is_refused" {
  command = plan

  override_data {
    target = data.vault_generic_secret.slack_app_ids
    values = { data = { muse = "" } }
  }

  expect_failures = [slackapp_application.this]
}

terraform {
  required_version = ">= 1.11"

  required_providers {
    slackapp = {
      source  = "yumemi-inc/slackapp"
      version = "~> 0.5"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.10"
    }
  }

  cloud {
    workspaces {
      name = "tf-agents"
    }
  }
}

provider "vault" {
  skip_child_token = true
}

ephemeral "vault_kv_secret_v2" "slack_config" {
  mount = "secrets-external"
  name  = "slack/workspace/config"
}

provider "slackapp" {
  app_configuration_token = ephemeral.vault_kv_secret_v2.slack_config.data.app_config_token
}

# Empty on purpose: a run on this module reads the manifests without planning the root.
terraform {
  required_version = ">= 1.11"

  required_providers {
    slackapp = {
      source = "yumemi-inc/slackapp"
    }
    vault = {
      source = "hashicorp/vault"
    }
  }
}

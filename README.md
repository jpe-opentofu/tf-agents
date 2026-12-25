# tf-agents

OpenTofu root of the agents group. It holds the group's Slack apps as code and runs in the Terrakube workspace `tf-agents`.

## Slack apps

| App | Manifest | What it may do |
| --- | --- | --- |
| Muse | [`slack/muse.json`](slack/muse.json) | Read and write only in channels it is invited to |

To add an app:

1. Create it in Slack and store its ID in OpenBao, `config/slack/agents`, with the file name as the key.
2. Add `slack/<app>.json` and `slack/<app>.svg`.
3. Merge. The next run imports the app and applies the manifest.

After a change of rights, a person installs the app again in Slack. To remove a right, revoke the app's token first: Slack only ever adds rights to
an existing token.

The provider cannot set an icon. Export the SVG as a PNG of 1024 x 1024 and set it with Slack's `apps.icon.set` method.

Icon symbols come from [Lucide](https://lucide.dev) (ISC licence).

## Depends on

- OpenBao: `secrets-external/slack/workspace/config` and `config/slack/agents`, read through the workspace's own role.
- Terrakube: the workspace is declared in [tf-terrakube](https://github.com/jpe-opentofu/tf-terrakube).

## Test

```sh
tofu init -backend=false
tofu test
```

<!-- BEGIN_TF_DOCS -->
## Requirements

The following requirements are needed by this module:

- terraform (>= 1.11)

- slackapp (~> 0.5)

- vault (~> 5.10)

## Providers

The following providers are used by this module:

- slackapp (~> 0.5)

- vault (~> 5.10)

## Modules

No modules.

## Resources

The following resources are used by this module:

- [vault_generic_secret.slack_app_ids](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/data-sources/generic_secret) (data source)

## Required Inputs

No required inputs.

## Optional Inputs

No optional inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->

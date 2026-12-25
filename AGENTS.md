# tf-agents

The OpenTofu root of the `agents` group, for the Terrakube workspace `tf-agents`.

- `slack/<app>.json` is the manifest of one Slack app, `slack/<app>.svg` the source of its icon.
- Create an app in Slack first; the root imports it by its ID. Never let the root create one: Slack then returns credentials that land in state.
- The app IDs and the app configuration token come from OpenBao at run time. Never commit an ID or a token.
- Applies run in Terrakube, from a merged commit on `main`.

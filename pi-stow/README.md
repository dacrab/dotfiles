# Pi

Tracks `settings.json` only: model defaults, packages, theme, thinking budgets
and compaction.

Runtime state (sessions, model catalogs, installed package files) and
credentials stay outside the repo under `~/.pi/agent/`; Pi recreates generated
files as needed. `auth.json` is untracked — keep it there with mode `600`.
Pi self-writes `lastChangelogVersion` and `extensionChangelogVersions` into
`settings.json`; leave those generated keys out of the repo.

# Personal Vault

A long-term, Git-managed Obsidian knowledge base for personal learning, projects, and debugging notes.

## Structure

```
Personal Vault
├── .obsidian/          # Obsidian config (tracked selectively)
├── .gitignore          # Git exclusion rules
├── README.md           # This file
└── *.md / *.base       # Notes and Obsidian Bases views
```

## Git Usage

- Default branch: `main`
- Single-user workflow: direct commits to `main`, no PR process
- Remote: GitHub Private Repository (configure manually)
- Obsidian community plugin: Terminal (console/shell integration)

### Commit Convention

| Prefix    | Usage                         |
|-----------|-------------------------------|
| `learn:`  | Learning notes, book summaries |
| `project:`| Project documentation, plans   |
| `debug:`  | Debug records, error traces    |
| `refactor:`| Note restructuring, cleanup  |
| `docs:`   | Vault config, README updates   |

Example: `learn: rust ownership model summary`

## Obsidian Git Strategy

**Tracked** (sync across devices):
- `.obsidian/app.json` — editor settings
- `.obsidian/appearance.json` — theme/CSS
- `.obsidian/core-plugins.json` — core plugin toggles
- `.obsidian/community-plugins.json` — community plugin list
- `.obsidian/plugins/*/data.json` — plugin settings
- `.obsidian/plugins/*/manifest.json` — plugin metadata
- `.obsidian/graph.json` — graph view config

**Ignored** (device-specific or regeneratable):
- `.obsidian/workspace.json` — window layout (conflicts on multi-device)
- `.obsidian/workspace-mobile.json` — mobile layout
- `.obsidian/plugins/*/main.js` — compiled plugin code (2+ MB)
- `.obsidian/plugins/*/styles.css` — compiled plugin styles
- `.obsidian/cache` — internal cache

## Security

This vault MUST NOT contain: `.env`, API keys, SSH private keys, tokens, or credentials.
If found, they are auto-ignored via `.gitignore`.

## Cross-Device Sync

1. Push to GitHub Private Repo
2. On another device: `git clone` → open as Obsidian Vault
3. Obsidian will regenerate `workspace.json` and plugin `main.js` on launch
4. Daily sync: `git pull` → edit → `git add && git commit && git push`

## Reuse for Work Vault

This configuration is designed to be reusable at `~/Vaults/Work`.
See `scripts/vault-init.sh` for automated setup.
Work Vault defaults to **no remote repository** (no push).
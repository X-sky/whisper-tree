# Personal Vault

A long-term, Git-managed Obsidian knowledge base for personal learning, projects, and debugging notes. Designed as a Second Brain for a software engineer — supporting AI engineering, system design, and software development knowledge accumulation over 3–10 years.

## Vault Directory Map

```
personal-vault
├── 00-inbox/            # Capture everything first, organize later
├── 01-projects/         # Active projects with Decisions.md and TODO.md
├── 02-knowledge/        # Atomic notes — one concept per file
│   ├── ai/              # ML, LLMs, AI engineering
│   ├── backend/         # Server-side, APIs, concurrency
│   ├── frontend/        # UI, rendering, state management
│   ├── database/        # Storage engines, data modeling
│   ├── devops/          # CI/CD, infra, observability
│   ├── system-design/   # Architecture patterns, distributed systems
│   ├── security/        # Auth, encryption, threat modeling
│   ├── software-engineering/ # Practices, testing, team processes
│   └── knowledge-map.md # MOC — living index with [[links]]
├── 03-career/           # Resume, interview prep, leadership, architecture
│   ├── resume/
│   ├── interview/
│   ├── leadership/
│   └── architecture/
├── 04-content/          # Writing output
│   ├── drafts/          # Work in progress
│   └── published/       # Finalized articles
├── 05-daily/            # Daily learning and reflection logs
├── 06-archive/          # Completed projects, deprecated notes
├── templates/           # Note templates (Daily, Project, Decision, Debug, Concept)
├── .obsidian/           # Obsidian config (tracked selectively)
├── .gitignore           # Git exclusion rules
├── scripts/             # Reusable vault-init.sh for Work Vault
└── README.md            # This file
```

## Usage Principles

### 1. Inbox first

Capture ideas in `00-inbox/` before thinking about where they belong. Perfection at capture time kills momentum. Organize later.

### 2. Regular review

Weekly: process Inbox notes into Knowledge or Projects. Monthly: review Knowledge Map for gaps and stale links. The vault stays useful only if you maintain it.

### 3. Atomic notes

**One file, one concept.** Never create "Redis大全.md" or "JavaScript大全.md". Instead:
- `Redis缓存击穿.md`
- `Redis持久化.md`
- `EventLoop.md`
- `Transformer.md`

Atomic notes are linkable, searchable, and reusable across contexts.

### 4. Bidirectional links

Use `[[wikilinks]]` aggressively. Links are the real structure of your knowledge base — directories are just rough buckets. Every note should connect to at least one other note.

### 5. Write your understanding, not others' words

Never copy-paste articles. Read, understand, then write your version. If you can't explain it simply, you don't own it yet. The `我的理解` section in Concept Notes is the most valuable part.

### 6. Debug and Decision notes are your highest-value assets

When you solve a hard bug or make a significant architecture choice, record it thoroughly. Code changes, but reasoning decays. Six months later, you'll wonder "why did we do it this way?" — your Decisions.md answers that.

### 7. Long-term maintenance over perfect structure

The vault is a living system. Don't redesign the directory structure every quarter. Instead, keep adding notes, linking them, and reviewing the MOC. Structure emerges from links, not from folders.

---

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
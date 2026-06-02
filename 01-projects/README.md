# 01-projects

Active projects, side projects, and significant undertakings that span more than one note.

## What belongs here

- Any project you are actively working on
- Side projects, open-source contributions
- Learning projects (e.g., "build a distributed KV store")
- Infrastructure or tooling improvements at work

## What does NOT belong here

- Single-concept notes → `02-knowledge/`
- Daily reflections → `05-daily/`
- Draft articles → `04-content/drafts/`

## Naming

Use the project name as the directory name. Keep it short and recognizable.

Examples:
- `distributed-kv-store/`
- `cli-refactor/`
- `ml-pipeline-optimization/`

## Recommended project structure

Each project directory should contain:

```
project-name/
├── README.md        # Project overview, goals, status
├── Notes.md         # Working notes, discoveries, links
├── Decisions.md     # Architecture and design decisions — WHY, not WHAT
├── TODO.md          # Remaining work, next steps
```

### Why Decisions.md matters

Decisions.md is the highest-value asset in your vault. Code changes, but the reasoning behind choices decays fast. Record:

- **Why** you chose this approach
- **Why** you rejected alternatives
- **What risks** you accepted
- **What tradeoffs** you made

Future you (or your team) will thank you when revisiting a system 6 months later and wondering "why did we do it this way?"

## When a project ends

Move completed or abandoned projects to `06-archive/`. Keep Decisions.md — it stays valuable even after the project is done.
# 02-knowledge

Core knowledge base. This is the "second brain" — structured, atomic, linked notes on concepts, techniques, and domains you have studied.

## Principles

### 1. Atomic notes

**One file, one concept.** Do not create encyclopedic overview files.

Bad:
- `Redis大全.md` — too broad, impossible to link to a specific point
- `JavaScript大全.md` — same problem

Good:
- `Redis缓存击穿.md` — focused, linkable
- `Redis持久化.md` — focused, linkable
- `EventLoop.md` — focused, linkable
- `Transformer.md` — focused, linkable

Why: Atomic notes let you [[link]] precisely, reuse concepts across contexts, and find things via search or graph view.

### 2. Write your understanding

Never copy-paste articles. Read, understand, then write **your version** in your own words. If you can't explain it simply, you don't understand it yet.

### 3. Link aggressively

Every note should connect to related notes via `[[wikilinks]]`. Links are the structure — directories are just rough buckets. The real knowledge graph lives in the links.

### 4. Review and refine

Knowledge notes improve over time. Revisit, add examples, correct mistakes, add new links. A note is a living document, not a snapshot.

## What belongs here

- Concepts, techniques, patterns you have learned
- "How X works" explanations (in your words)
- Comparisons, tradeoffs, decision criteria
- Mental models, abstractions

## What does NOT belong here

- Raw dumps → process first, then move here
- Project-specific work → `01-projects/`
- Unprocessed ideas → `00-inbox/`

## Naming

Use the concept name. Be specific. Prefer nouns over verbs.

Examples:
- `CAP定理.md`
- `ConsistentHashing.md`
- `OAuth2Flow.md`
- `BTree vs LSMTree.md`
- `Transformer.md`

## Directory map

| Directory | Scope |
|-----------|-------|
| [[ai/]] | Machine learning, LLMs, AI engineering, training, inference |
| [[backend/]] | Server-side, APIs, frameworks, concurrency |
| [[frontend/]] | UI, rendering, state management, web standards |
| [[database/]] | Storage engines, query optimization, data modeling |
| [[devops/]] | CI/CD, infra, containers, observability |
| [[system-design/]] | Architecture patterns, distributed systems, scalability |
| [[security/]] | Auth, encryption, threat models, compliance |
| [[software-engineering/]] | Practices, testing, code quality, team processes |

See [[Knowledge Map]] for the full MOC with link placeholders.
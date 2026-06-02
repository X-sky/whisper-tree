#!/bin/bash
# vault-init.sh — Initialize an Obsidian Vault as a Git-managed knowledge base
# Usage: ./vault-init.sh <vault-path> [--with-remote <remote-url>]
# Example (Personal): ./vault-init.sh ~/Vaults/Personal --with-remote git@github.com:user/personal-vault.git
# Example (Work):     ./vault-init.sh ~/Vaults/Work

set -euo pipefail

VAULT_PATH="${1:?Usage: vault-init.sh <vault-path> [--with-remote <url>]}"
REMOTE_URL=""
if [[ "${2:-}" == "--with-remote" ]]; then
  REMOTE_URL="${3:?--with-remote requires a URL}"
fi

# Resolve path
VAULT_PATH="$(cd "$VAULT_PATH" 2>/dev/null && pwd || mkdir -p "$VAULT_PATH" && cd "$VAULT_PATH" && pwd)"
echo "Vault path: $VAULT_PATH"

cd "$VAULT_PATH"

# --- Git init ---
if [ ! -d .git ]; then
  git init
  git checkout -b main 2>/dev/null || git branch -m master main 2>/dev/null || true
  echo "Git initialized (branch: main)"
else
  CURRENT_BRANCH=$(git branch --show-current)
  if [ "$CURRENT_BRANCH" != "main" ]; then
    git branch -m "$CURRENT_BRANCH" main
  fi
  echo "Git already initialized (branch: main)"
fi

# --- .gitignore ---
if [ ! -f .gitignore ]; then
  cat > .gitignore <<'GITIGNORE'
# Obsidian Workspace (device-specific, conflict-prone)
.obsidian/workspace.json
.obsidian/workspace-mobile.json

# Obsidian Cache
.obsidian/cache
.obsidian/plugins/*/cache

# Plugin compiled assets (large, regeneratable)
.obsidian/plugins/*/main.js
.obsidian/plugins/*/styles.css

# Obsidian internal
.obsidian/trash
.trash/

# OS junk
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
Thumbs.db
ehthumbs.db
Desktop.ini

# Security: NEVER commit
.env
.env.*
*.pem
*.key
*.secret
*.token
credentials.json
id_rsa*
id_ed25519*

# Obsidian Sync conflict files
*.sync-conflict-*

# Obsidian Bases cache
.obsidian/bases/

# Large binary noise
*.mp4 *.mov *.avi *.mkv *.wav *.flac
*.zip *.tar *.gz *.rar *.7z
*.exe *.dll *.so

# Editor / IDE
.vscode/
.idea/
*.swp *.swo *~

# Node
node_modules/
package-lock.json
GITIGNORE
  echo ".gitignore created"
else
  echo ".gitignore already exists (skipped)"
fi

# --- Remote (optional) ---
if [ -n "$REMOTE_URL" ]; then
  git remote add origin "$REMOTE_URL" 2>/dev/null || git remote set-url origin "$REMOTE_URL"
  echo "Remote configured: $REMOTE_URL"
else
  echo "No remote configured (add later with: git remote add origin <url>)"
fi

# --- Initial commit ---
git add .gitignore
if [ -d .obsidian ]; then
  git add .obsidian/
fi
# Add any existing markdown/base files
git add '*.md' '*.base' 2>/dev/null || true

git commit -m "docs: initialize vault with git config and .gitignore" --allow-empty

echo ""
echo "=== Vault initialized ==="
echo "Path:   $VAULT_PATH"
echo "Branch: main"
echo "Remote: ${REMOTE_URL:-none}"
echo ""
echo "Next steps:"
if [ -n "$REMOTE_URL" ]; then
  echo "  git push -u origin main"
else
  echo "  git remote add origin <url>"
  echo "  git push -u origin main"
fi
echo "  Open in Obsidian → Settings → Community Plugins → reinstall plugins"
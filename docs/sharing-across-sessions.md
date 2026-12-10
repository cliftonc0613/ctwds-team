# Sharing claude-seo and claude-blog across sessions

Pinned versions: claude-seo v2.7.1, claude-blog v2.4.0.

## Local sessions (terminal, desktop app)
Open any session inside a clone of this repo and trust the folder. The committed
.claude/settings.json registers both marketplaces and enables both plugins.
First time on a machine, install once:

    claude plugin marketplace add AgriciDaniel/claude-seo
    claude plugin install claude-seo@agricidaniel-claude-seo --scope project
    claude plugin marketplace add AgriciDaniel/claude-blog
    claude plugin install claude-blog@agricidaniel-blog --scope project

## Cloud sessions and scheduled tasks
Anthropic-hosted cloud sessions do not add marketplaces declared in a repo, and they
start from a fresh VM each run. Do both of these:
1. Attach this repo to the task, so CLAUDE.md, the playbooks and RANKED-meta-prompt.md load.
2. Paste scripts/cloud-setup.sh into the cloud environment's Setup script box.
   It installs both tools to ~/.claude inside the VM, pinned to the tags above.
   Hook enforcement from the claude-seo plugin is best-effort with this route.

## Upgrading
Read the release notes, change the tags in .claude/settings.json and scripts/cloud-setup.sh
together, then run /seo doctor in one session before the weekly tasks pick it up.

## Secrets
API keys (DataForSEO, Google, Gemini) go in the cloud environment variables, never in this repo.
This repo is public. Keep client data and credentials out of it.

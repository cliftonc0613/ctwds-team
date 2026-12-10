#!/usr/bin/env bash
# Paste the contents of this file into the cloud environment's "Setup script" box
# (Claude Code on the web > environment settings). Cloud sessions ignore the
# marketplaces declared in .claude/settings.json, so this installs the two tools
# with their own installers, pinned to release tags.
# Bump the tags below on purpose, after reading the release notes.
set -euo pipefail
SEO_TAG="v2.7.1"
BLOG_TAG="v2.4.0"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

git clone --depth 1 --branch "$SEO_TAG" https://github.com/AgriciDaniel/claude-seo.git "$WORK/claude-seo"
CLAUDE_SEO_TAG="$SEO_TAG" bash "$WORK/claude-seo/install.sh"

git clone --depth 1 --branch "$BLOG_TAG" https://github.com/AgriciDaniel/claude-blog.git "$WORK/claude-blog"
bash "$WORK/claude-blog/install.sh"

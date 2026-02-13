---
name: cross-repo
description: Use when a job requires working on the flmlnk_convex_codex product repository. This skill sets up the cross-repo environment by cloning the product codebase into /job/tmp/flmlnk_convex_codex and providing guidance on how to navigate the Convex-based project structure.
---

# Cross-Repo: Working on flmlnk_convex_codex

Use this skill when the job requires reading, modifying, or analyzing the Flmlnk product codebase.

## Setup

```bash
# Clone the product repo into tmp (gitignored)
cd /job/tmp
git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
cd flmlnk_convex_codex

# Install dependencies
npm install

# Check the project structure
ls -la
```

## Key Directories

After cloning, orient yourself:
- `convex/` — Backend functions (queries, mutations, actions) and schema
- `convex/schema.ts` — Database schema definition
- `src/` or `app/` — Frontend code (check what exists)
- `package.json` — Dependencies and scripts

## Read Context First

Always read these files before making changes:
```bash
# Check for project docs
cat README.md 2>/dev/null || true
cat CLAUDE.md 2>/dev/null || true

# Understand the schema
cat convex/schema.ts 2>/dev/null || true
```

## Creating a PR

```bash
cd /job/tmp/flmlnk_convex_codex
git checkout -b bot/<descriptive-name>
git add -A
git commit -m "flmlnk-bot: <description>"
gh pr create --title "<title>" --body "<body>"
```

## Full Reference

For detailed cross-repo instructions, see:
```bash
cat /job/operating_system/FLMLNK_CONTEXT.md
```

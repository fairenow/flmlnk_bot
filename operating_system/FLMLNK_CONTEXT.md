# Flmlnk Product Context

This document provides the agent with knowledge about the Flmlnk product and how to work on it.

## What is Flmlnk?

Flmlnk is a web platform. The product codebase lives in a separate repository: `flmlnk_convex_codex`.

## Tech Stack (Product Repo)

- **Backend**: Convex (real-time serverless backend — functions, database, file storage)
- **Frontend**: Web-based (check the product repo for specifics — likely React/Next.js)
- **Repository**: `flmlnk_convex_codex` under the same GitHub owner

## Working Across Repositories

When a job requires changes to the Flmlnk product (not this bot), follow this workflow:

### 1. Clone the Product Repo

```bash
# Clone flmlnk_convex_codex into a working directory
cd /job/tmp
git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
cd flmlnk_convex_codex
```

The `GH_TOKEN` credential (available via `gh auth`) gives you push access.

### 2. Understand Before Changing

Before making any changes:
- Read the product repo's README, CLAUDE.md, or equivalent docs
- Understand the Convex schema (`convex/schema.ts` or similar)
- Check existing patterns in the codebase before introducing new ones

### 3. Branch, Commit, PR

```bash
cd /job/tmp/flmlnk_convex_codex
git checkout -b bot/<descriptive-branch-name>
# ... make changes ...
git add -A
git commit -m "flmlnk-bot: <description of change>"
gh pr create --title "<title>" --body "<description>"
```

### 4. Report Back

Always include in your job output:
- What you changed and why
- The PR URL
- Any follow-up work needed

## Common Product Tasks

These are the types of tasks the agent commonly handles for Flmlnk:

| Task Type | Description |
|-----------|-------------|
| **Feature implementation** | Build new features in flmlnk_convex_codex |
| **Bug investigation** | Reproduce, diagnose, and fix bugs |
| **Dependency audit** | Check for outdated/vulnerable packages |
| **Research** | Investigate APIs, libraries, or approaches for upcoming features |
| **Content/data tasks** | Seed data, update content, manage Convex data |
| **Monitoring** | Check deployment health, error rates, performance |
| **Documentation** | Update docs, add inline comments, create guides |
| **Competitive research** | Analyze similar products and report findings |

## Convex-Specific Knowledge

When working with Convex:
- **Functions** live in `convex/` directory (queries, mutations, actions)
- **Schema** is defined in `convex/schema.ts`
- **Deployment** is managed via `npx convex deploy` or `npx convex dev`
- **Environment variables** are set via the Convex dashboard or `npx convex env`
- **Real-time**: Convex queries are automatically reactive — no polling needed
- Refer to Convex docs at https://docs.convex.dev for API reference

## What This Bot Repo Handles

This bot repo (`flmlnk_bot`) is the **orchestration layer** — it does NOT contain the product code. It:
- Schedules recurring tasks (cron jobs) that may touch the product repo
- Responds to Telegram messages for task management
- Runs autonomous agent jobs via Docker containers
- Monitors and reports on the Flmlnk product
- Handles research and external tasks that support the product

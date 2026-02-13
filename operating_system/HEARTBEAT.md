# Flmlnk Heartbeat Tasks

Perform the following checks and save a summary to `operating_system/HEARTBEAT_STATUS.md`.

## Checks

1. **Product repo health**: Clone flmlnk_convex_codex (see operating_system/FLMLNK_CONTEXT.md) and check:
   - Does `npm install` succeed?
   - Does `npx tsc --noEmit` pass (if TypeScript is configured)?
   - Are there any `npm audit` vulnerabilities with severity high or critical?

2. **Recent activity**: Check the last 5 commits on flmlnk_convex_codex:
   ```bash
   cd /job/tmp/flmlnk_convex_codex
   git log --oneline -5
   ```

3. **Open PRs**: Check for any open PRs on the product repo:
   ```bash
   gh pr list --repo ${GH_OWNER}/flmlnk_convex_codex --state open
   ```

4. **Open issues**: Check for any open issues:
   ```bash
   gh issue list --repo ${GH_OWNER}/flmlnk_convex_codex --state open --limit 10
   ```

## Output

Write a brief status report to `operating_system/HEARTBEAT_STATUS.md` with:
- Overall health: OK / WARNING / ISSUE
- Build status (install + type check)
- Security vulnerabilities (if any)
- Open PRs and issues count
- Any items that need attention

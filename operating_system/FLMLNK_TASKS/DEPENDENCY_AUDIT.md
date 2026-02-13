# Flmlnk — Weekly Dependency Audit

You are running a weekly dependency audit for the Flmlnk product.

## Instructions

1. **Clone the product repo**:
   ```bash
   cd /job/tmp
   git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
   cd flmlnk_convex_codex
   ```

2. **Check for outdated packages**:
   ```bash
   npm outdated 2>&1 || true
   ```

3. **Check for known vulnerabilities**:
   ```bash
   npm audit 2>&1 || true
   ```

4. **Check Convex version** — search for the latest Convex release:
   ```bash
   .pi/skills/brave-search/search.js "convex npm latest version changelog" --freshness pw -n 3 --content
   ```

5. **Generate a report** and save it to `operating_system/FLMLNK_TASKS/DEPENDENCY_REPORT.md`:
   - List any outdated packages (current vs latest version)
   - List any security vulnerabilities with severity
   - Note if Convex has a new version with notable changes
   - Recommend which updates are safe to apply vs which need review

## Guidelines

- Do NOT make any changes to the product repo — this is a read-only audit
- Focus on actionable findings, skip informational-only items
- If npm audit or outdated fails (e.g., no lockfile), note it and move on

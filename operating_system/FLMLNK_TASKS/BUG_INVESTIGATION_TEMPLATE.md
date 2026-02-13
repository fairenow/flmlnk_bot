# Flmlnk — Bug Investigation Template

Use this template when creating a job to investigate a bug in flmlnk_convex_codex.

---

## Bug Report

[DESCRIBE THE BUG HERE]

## Instructions

1. Read `operating_system/FLMLNK_CONTEXT.md` for cross-repo workflow instructions.

2. Clone the product repo:
   ```bash
   cd /job/tmp
   git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
   cd flmlnk_convex_codex
   ```

3. Investigate the bug:
   - Search for relevant code based on the bug description
   - Trace the data flow (frontend → Convex function → database)
   - Check for edge cases, race conditions, or missing validation
   - Look at recent commits that may have introduced the issue

4. Determine if you can fix it:
   - **If the fix is clear and low-risk**: Create a branch, implement the fix, open a PR
   - **If the fix is complex or risky**: Write a diagnostic report only (no code changes)

5. If fixing:
   ```bash
   git checkout -b fix/[BRANCH-NAME]
   # ... make changes ...
   git add -A
   git commit -m "fix: [DESCRIPTION]"
   gh pr create --title "fix: [TITLE]" --body "[BODY]"
   ```

6. Write a report in your job output:
   - Root cause analysis
   - Files involved
   - Fix applied (or recommended fix if not applied)
   - PR URL (if fix was applied)
   - Any related issues that should be addressed

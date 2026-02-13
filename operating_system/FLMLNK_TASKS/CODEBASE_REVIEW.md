# Flmlnk — Weekly Codebase Review

You are running a weekly review of the flmlnk_convex_codex codebase to identify maintenance items.

## Instructions

1. **Clone the product repo**:
   ```bash
   cd /job/tmp
   git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
   cd flmlnk_convex_codex
   ```

2. **Review recent commits** (last 7 days):
   ```bash
   git log --oneline --since="7 days ago"
   ```

3. **Check for code quality issues**:
   - Look for TODO/FIXME/HACK comments: `grep -rn "TODO\|FIXME\|HACK" --include="*.ts" --include="*.tsx" --include="*.js" .`
   - Check for any TypeScript errors if a tsconfig exists: `npx tsc --noEmit 2>&1 | head -50 || true`
   - Check for unused exports or dead code patterns

4. **Review Convex functions**:
   - List all Convex functions: `ls convex/`
   - Check for functions that might need optimization (large queries, missing indexes)
   - Look for any schema inconsistencies

5. **Generate a review report** and save it to `operating_system/FLMLNK_TASKS/CODEBASE_REVIEW_REPORT.md`:
   - Summary of recent changes
   - Code quality findings (TODOs, type errors, dead code)
   - Convex-specific observations
   - Recommended maintenance tasks (prioritized)

## Guidelines

- Do NOT make changes — this is a review only
- Focus on actionable items, skip minor style issues
- Prioritize findings by impact: security > bugs > performance > maintainability

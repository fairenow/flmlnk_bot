# Flmlnk — Feature Implementation Template

Use this template when creating a job to implement a feature in flmlnk_convex_codex.

---

## Task

[DESCRIBE THE FEATURE HERE]

## Instructions

1. Read `operating_system/FLMLNK_CONTEXT.md` for cross-repo workflow instructions.

2. Clone the product repo:
   ```bash
   cd /job/tmp
   git clone https://github.com/${GH_OWNER}/flmlnk_convex_codex.git
   cd flmlnk_convex_codex
   ```

3. Read the codebase to understand:
   - The existing architecture and patterns
   - The Convex schema (`convex/schema.ts`)
   - Related existing code

4. Create a feature branch:
   ```bash
   git checkout -b feature/[BRANCH-NAME]
   ```

5. Implement the feature:
   - Follow existing code patterns and conventions
   - Add Convex functions (queries/mutations/actions) as needed
   - Update the schema if new tables or fields are required
   - Write clean, typed code

6. Verify your changes:
   - Run any existing tests
   - Check for TypeScript errors: `npx tsc --noEmit`
   - Ensure Convex functions are valid: `npx convex dev --once` (if possible)

7. Commit and create a PR:
   ```bash
   git add -A
   git commit -m "feat: [DESCRIPTION]"
   gh pr create --title "[TITLE]" --body "[BODY]"
   ```

8. Report the PR URL in your job output.

# Flmlnk — Daily Product Research

You are running a daily research scan to gather relevant information for the Flmlnk product.

## Instructions

1. **Search for Convex updates and ecosystem news**:
   ```bash
   .pi/skills/brave-search/search.js "Convex dev updates new features" --freshness pd -n 5 --content
   ```

2. **Search for relevant web platform trends**:
   ```bash
   .pi/skills/brave-search/search.js "web app development trends real-time backend" --freshness pw -n 3 --content
   ```

3. **Search for competitive landscape** (adjust search terms based on what Flmlnk does):
   ```bash
   .pi/skills/brave-search/search.js "film link platform media sharing app" --freshness pw -n 3 --content
   ```

4. **Generate a brief digest** and save it to `operating_system/FLMLNK_TASKS/RESEARCH_DIGEST.md`:
   - Convex ecosystem updates (new features, breaking changes, best practices)
   - Relevant industry trends
   - Competitive moves worth noting
   - Any items that suggest action (e.g., "Convex released X — we should adopt it")

## Guidelines

- Keep it concise — bullet points, not essays
- Only include genuinely useful findings
- If nothing noteworthy, a one-liner "No notable updates today" is fine
- Overwrite the previous digest each run

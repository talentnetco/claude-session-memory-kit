<!--
  CLAUDE.md Snippet — Session Memory Kit

  Paste this section into your project's CLAUDE.md file.
  Adjust the file paths if your project uses a different structure.
  Delete this HTML comment after pasting.
-->

## Project Memory System

### Files to Read at Session Start
1. **`STATUS.md`** — ALWAYS read first. Current phase, recent sessions, test counts, roadmap.
2. **`docs/DECISIONS.md`** — Read when touching architecture or asking "why was X built this way?"
3. **`docs/LEARNINGS.md`** — Read when debugging or working in a subsystem with known gotchas.

### Updating Project Memory (at session end, when asked to update progress)
1. **`STATUS.md`:** Bump session count, update status fields, replace oldest session row (keep 5), update roadmap.
2. **`docs/DECISIONS.md`:** If a new architectural decision was made, append an ADR entry.
3. **`docs/LEARNINGS.md`:** If a non-obvious gotcha was discovered, add it to the relevant subsystem category.
4. **Enforce line budgets** — mandatory on every update:
   - STATUS.md: 100 lines (rotate session rows)
   - DECISIONS.md: 150 lines → archive oldest ADRs to `docs/DECISIONS-archive.md`
   - LEARNINGS.md: 120 lines → archive stable subsections to `docs/LEARNINGS-archive.md`
5. Do NOT log file-by-file changes — `git log` provides that.
6. Do NOT create detailed session narratives — keep entries concise.

### Historical Reference
- Archived ADRs: `docs/DECISIONS-archive.md` (consult when investigating past decisions)
- Archived learnings: `docs/LEARNINGS-archive.md` (consult when debugging known subsystems)
- Git commit history: `git log --oneline -30`

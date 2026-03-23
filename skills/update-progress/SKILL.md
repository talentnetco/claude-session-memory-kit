---
name: update-progress
description: Update project memory files at end of session. Updates STATUS.md, and optionally DECISIONS.md and LEARNINGS.md.
---

# Update Progress

Update the project memory files to reflect work done in this session.

## Steps

### 1. Gather session info

Determine the following from the current session context:
- **Session number:** Read `STATUS.md`, take the highest session number in the table, add 1.
- **Date:** Today's date (YYYY-MM-DD).
- **Commit:** Run `git log --oneline -1` to get the latest commit hash and message.
- **Summary:** Write a short (< 80 chars) summary of what was accomplished.
- **Test counts:** Run the project's test suite in collection-only / dry-run mode to get current counts (e.g., `pytest --co -q`, `vitest run --reporter=dot`, `npm test -- --listTests`). If tests weren't modified this session, keep the existing counts from STATUS.md.
- **Phase:** Determine if the project phase changed (e.g., from "Alpha" to "Beta").

### 2. Validate existing "Up Next" items

Before editing STATUS.md, cross-check each existing "Up Next" item against the codebase to detect stale entries:

- Run `git log --oneline -60` and scan for commits that suggest the item is done.
- Check whether the relevant files/features exist (`Glob` or `Grep` a key term from the item).
- If an item appears complete, remove it. If unsure, keep it but note uncertainty.

This step is mandatory — do NOT skip it. Stale "Up Next" items cause session-start confusion.

### 3. Update STATUS.md

- Update the HTML comment: session number, date, commit hash.
- Update "Current State" fields (phase, tests, CI) if changed.
- Add the new session as the first row in the "Recent Sessions" table.
- Remove the oldest (bottom) row to keep exactly 5 rows.
- Update "Up Next": remove validated-complete items, add new items from this session, reorder as needed.

### 4. Conditionally update docs/DECISIONS.md

Only if an architectural decision was made this session. Ask the user:
> "Any architectural decisions worth recording? (e.g., new technology choice, pattern change, data model change)"

If yes, append an ADR entry following the existing format:
```
### ADR-NNN: [Title] (Session N, YYYY-MM-DD)
**Context:** [1-2 sentences]
**Decision:** [1-2 sentences]
**Consequence:** [1 sentence]
```

Number it sequentially after the last ADR in the file.

### 5. Conditionally update docs/LEARNINGS.md

Only if a non-obvious gotcha was discovered this session. Ask the user:
> "Any technical gotchas discovered? (e.g., surprising behavior, workaround needed, debugging insight)"

If yes, add a bullet to the relevant subsystem category. If no category fits, create a new one.

### 6. Enforce line budgets

After all updates, check line counts for each memory file:

| File | Budget | Archive target |
|------|--------|----------------|
| `STATUS.md` | 100 lines | N/A (rotate session rows) |
| `docs/DECISIONS.md` | 150 lines | `docs/DECISIONS-archive.md` |
| `docs/LEARNINGS.md` | 120 lines | `docs/LEARNINGS-archive.md` |

If a file exceeds its budget:

**STATUS.md:** Should self-regulate via the 5-row session table rotation. If it still exceeds 100 lines, trim the "Up Next" section or condense the schema/structure section.

**DECISIONS.md:** Move the oldest ADRs (lowest numbers) to `docs/DECISIONS-archive.md`. Update the "archived" header line in DECISIONS.md to reflect the new range. Archive enough ADRs to bring the file ~20% below budget (~120 lines). When archiving, condense older ADRs to 3-4 lines each to keep the archive compact.

**LEARNINGS.md:** Move the most stable/foundational subsystem sections (those least likely to be re-encountered) to `docs/LEARNINGS-archive.md`. Update the "Archived subsystems" note at the top. Condense older entries that overlap or are subsumed by newer ones.

This step is mandatory — do NOT skip it. Budget enforcement keeps context windows efficient across sessions.

### 7. Confirm

Show the user a diff-style summary of what was changed in each file, including any archival moves.

## Rules

- Do NOT log file-by-file changes — `git log` provides that.
- Do NOT create detailed session narratives — keep entries concise.
- Do NOT update anything if no commits were made this session (inform the user and skip).
- Enforce line budgets every time: STATUS.md ≤ 100, DECISIONS.md ≤ 150, LEARNINGS.md ≤ 120.
- When archiving, preserve all information — compress, don't delete.

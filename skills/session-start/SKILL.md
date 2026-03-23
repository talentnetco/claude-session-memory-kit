---
name: session-start
description: Read project memory files to catch up on project state at the start of a new session.
---

# Session Start

Read the project memory files in order to establish context for this session.

## Steps

1. **Read `STATUS.md`** in the project root. Report:
   - Current phase
   - Session number and last commit
   - Test counts and CI status
   - The last 5 sessions (from the table)
   - What's up next on the roadmap

2. **Read `docs/LEARNINGS.md`** — Scan the gotchas list so you're aware of known pitfalls across subsystems.

3. **Read `docs/DECISIONS.md`** — Scan the ADR list so you know what architectural choices have been made and why.

4. **Summarize** what you now know in 5-10 lines. Ask the user what they'd like to work on.

## Important

- Do NOT skip any of the three files. If a file doesn't exist yet, note that and continue.
- Keep the summary concise — the user already knows the project.
- If archive files exist (`docs/DECISIONS-archive.md`, `docs/LEARNINGS-archive.md`), you do NOT need to read them at session start. Only consult archives when investigating a specific past decision or debugging a previously documented issue.

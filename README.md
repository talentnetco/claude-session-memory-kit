# Claude Session Memory Kit

A lightweight project memory system for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Two slash commands (`/session-start` and `/update-progress`) maintain three markdown files that give Claude persistent context across sessions.

## The Problem

Claude Code starts each session with no memory of previous work. You end up re-explaining project state, repeating decisions, and rediscovering the same gotchas.

## The Solution

Three plain-text markdown files that Claude reads at the start of each session and updates at the end:

| File | Purpose | Line Budget |
|------|---------|-------------|
| `STATUS.md` | Current phase, recent sessions, test counts, roadmap | 100 |
| `docs/DECISIONS.md` | Architectural Decision Records (ADRs) | 150 |
| `docs/LEARNINGS.md` | Non-obvious gotchas by subsystem | 120 |

Line budgets keep files focused. When a file exceeds its budget, older entries are automatically archived to a companion file (e.g., `docs/DECISIONS-archive.md`). This prevents unbounded growth while preserving all information.

## Quick Start

### 1. Clone and install

```bash
git clone https://github.com/talentnetco/claude-session-memory-kit.git
cd claude-session-memory-kit
./install.sh /path/to/your/project
```

The installer will:
- Install `/session-start` and `/update-progress` slash commands globally (`~/.claude/skills/`)
- Create `STATUS.md`, `docs/DECISIONS.md`, and `docs/LEARNINGS.md` in your project
- Offer to create a `CLAUDE.md` from the included template (if you don't already have one)

### 2. Fill in your CLAUDE.md

Open `CLAUDE.md` in your project root. The template has placeholder sections — fill in at minimum:
- **Section 1** — What your project does, what's in/out of scope
- **Section 3** — Your project's hard constraints (5-8 "never violate" rules)
- **Section 7** — Project structure, common commands, dev setup

The rest can be filled in as your project evolves. Each section has inline comments explaining what goes there.

> **Already have a CLAUDE.md?** Add just the memory section from `templates/CLAUDE-SNIPPET.md` instead.

### 3. Start using it

Open Claude Code in your project directory and use these two commands:

**Start of session:**
```
/session-start
```
Claude reads all three memory files and summarizes where things stand.

**End of session:**
```
/update-progress
```
Claude updates STATUS.md, optionally records decisions and learnings, enforces line budgets, and shows you what changed.

That's it. Over time, the memory files build up a rich context that Claude reads at the start of every session — decisions don't get re-debated, gotchas don't get re-discovered, and you never have to re-explain where things stand.

## How It Works

- **STATUS.md** is the "current state" snapshot. A rolling 5-session table provides recent context without unbounded growth. The "Up Next" section is validated against git history on every update to catch stale items.

- **DECISIONS.md** captures the *why* behind architectural choices. When Claude reads this at session start, it avoids re-debating settled decisions or contradicting past rationale.

- **LEARNINGS.md** captures the non-obvious. Gotchas that took time to debug get recorded so Claude (and you) don't hit them twice.

All three files are plain markdown, committed to your repo, and readable by humans and AI alike.

## Manual Installation

If you prefer not to use the install script:

```bash
# Install skills globally
mkdir -p ~/.claude/skills/session-start ~/.claude/skills/update-progress
cp skills/session-start/SKILL.md ~/.claude/skills/session-start/SKILL.md
cp skills/update-progress/SKILL.md ~/.claude/skills/update-progress/SKILL.md

# Set up templates in your project
cd /path/to/your/project
cp /path/to/kit/templates/STATUS.md ./STATUS.md
mkdir -p docs
cp /path/to/kit/templates/docs/DECISIONS.md ./docs/DECISIONS.md
cp /path/to/kit/templates/docs/LEARNINGS.md ./docs/LEARNINGS.md
```

Then either:
- Copy `CLAUDE.md` from the kit to your project root (full template), or
- Add the snippet from `templates/CLAUDE-SNIPPET.md` to your existing `CLAUDE.md`

## CLAUDE.md Template

This kit includes a full `CLAUDE.md` template (`CLAUDE.md` in the repo root) designed as an optimal baseline for any project. It captures structural patterns refined over 139+ sessions on a production application:

| Section | Purpose |
|---------|---------|
| Purpose & Scope | What the project does, in/out of scope, critical distinction |
| Role & Expertise | What persona Claude should adopt |
| Hard Constraints | "Never violate" rules (5-8 items max) |
| Positive Directives | "Always do" rules with implementation guidance |
| Domain Rules | Project-specific business logic |
| Modular Rules | Pointer to `.claude/rules/` for path-scoped rules |
| Quick Reference | File structure, commands, constants, dev setup, git strategy |
| Project Memory | Integration with the session memory kit (pre-filled) |
| Agent Invocation | When to consult specialized agents |

The template includes an HTML comment at the bottom with a customization guide explaining what to fill in first, what to add later, and what belongs elsewhere.

### What goes where

Claude Code supports two levels of instructions:

- **Global** (`~/.claude/CLAUDE.md`) — Your personal preferences across all projects (coding style, communication tone, preferred tools, security rules).
- **Project** (`<project-root>/CLAUDE.md`) — Project-specific rules, architecture, and the memory system configuration.

| Scope | Where | Examples |
|-------|-------|----------|
| Global | `~/.claude/CLAUDE.md` | Coding style, communication tone, preferred tools, security rules |
| Project | `<project>/CLAUDE.md` | Scope, constraints, domain rules, file structure, memory system |
| Scoped rules | `<project>/.claude/rules/` | Backend standards, frontend standards, domain terminology |
| Memory | `STATUS.md`, `docs/*.md` | Session state, decisions, learnings (managed by the skills) |

Don't put memory system instructions in your global CLAUDE.md — they're project-specific and belong in each project's CLAUDE.md alongside the memory files.

## Customization

### Test commands

The `/update-progress` skill tells Claude to "run the project's test suite in collection-only mode." If your test runner uses a non-standard command, either:

- Edit `~/.claude/skills/update-progress/SKILL.md` to specify your command
- Or add the command to your project's `CLAUDE.md` so Claude knows how to run tests

### Phase names

Phases are freeform strings. Use whatever fits: "Setup", "Alpha", "MVP", "Production", "v2.0", etc.

### Subsystem categories

The starter LEARNINGS.md includes generic categories (Database, Frontend, Backend, Testing, Dev Environment). Rename, remove, or add categories to match your project. Claude will create new categories as needed when recording gotchas.

### Line budgets

The defaults work well for most projects. To adjust, edit the budget numbers in both:
1. Your project's `CLAUDE.md` (the memory system snippet)
2. `~/.claude/skills/update-progress/SKILL.md` (the enforcement step)

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI
- A git repository (the skills use `git log` to gather session context)

## License

MIT

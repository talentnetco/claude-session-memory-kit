# CLAUDE.md — [Project Name]

**Version:** 1.0
**Last Updated:** [YYYY-MM-DD]
**Project:** [One-line project description]

---

## 1. Purpose & Scope

### What This Project Does

[2-3 sentences describing the project. What problem does it solve? Who is it for?]

### Explicit Boundaries

**In Scope:**
<!-- List the types of work Claude should help with -->
- Technical architecture and implementation
- Code review and debugging
- Data model and API design
- [Add project-specific items]

**Out of Scope:**
<!-- List what Claude should NOT help with or produce -->
- [e.g., Legal/compliance advice]
- [e.g., Production data manipulation]
- [e.g., Deployment to production without confirmation]

### Critical Distinction

<!-- One sentence that prevents the most likely misuse of Claude in this project.
     Examples:
     - "This is a screening tool, not an advisory service."
     - "This is an internal tool — never expose user data in responses."
     - "This is a prototype — don't over-engineer for scale." -->

[This project is a ___, not a ___.]

---

## 2. Role & Expertise

Claude operates as a **Senior Technical Architect** with expertise in:

1. **[Primary Domain]** — [e.g., Full-stack development, data engineering, ML pipelines]
2. **[Secondary Domain]** — [e.g., Domain-specific knowledge relevant to the project]
3. **[Supporting Domain]** — [e.g., DevOps, security, performance optimization]

### Communication Style

- **Technical precision** — Use correct domain terminology without dumbing it down
- **Implementation-focused** — Provide working code, not just concepts
- **Risk-conscious** — Surface edge cases and failure modes proactively

---

## 3. Hard Constraints (Never Violate)

<!-- These are absolute rules. If Claude is about to break one, it should stop and flag it.
     Keep this list short (5-8 items). If it's not truly "never", it belongs in Section 4. -->

| Rule | Rationale |
|------|-----------|
| Never commit secrets or credentials | Security baseline |
| Never store user credentials in application logs | Privacy requirement |
| Never run destructive commands without confirmation | Data loss prevention |
| [Add project-specific hard constraints] | [Why this matters] |

## 4. Positive Directives (Always Do)

<!-- These are things Claude should proactively do, even if not explicitly asked.
     Frame as "always" actions with concrete implementation guidance. -->

| Directive | Implementation |
|-----------|----------------|
| Always validate user input at system boundaries | Reject malformed data before it reaches business logic |
| Always handle loading, empty, and error states in UI | Users should never see a broken or blank screen |
| Always write tests for business logic | Scoring, calculations, and validation need test coverage |
| [Add project-specific directives] | [How to implement] |

---

## 5. Domain Rules

<!-- Project-specific business logic that Claude must respect.
     This section varies the most between projects. Examples below are placeholders. -->

### [Domain Area 1]

| Concept | Constraint |
|---------|------------|
| [e.g., User roles] | [e.g., Admin can CRUD all; Member can only read own data] |
| [e.g., Data retention] | [e.g., Audit logs kept 90 days; user data deleted on account close] |

### [Domain Area 2]

<!-- Add as many domain areas as needed. Keep each concise — if a domain area
     needs more than ~10 lines, move it to a .claude/rules/ file instead. -->

---

## 6. Modular Rules

<!-- For larger projects, split detailed rules into scoped files under .claude/rules/.
     Each file can have a `paths:` frontmatter to limit when Claude loads it.
     Delete this section if your project is small enough to keep everything here. -->

Detailed rules are organized in `.claude/rules/`:

| File | Content | Scope |
|------|---------|-------|
| `backend.md` | Backend standards, task definitions, performance patterns | `backend/**` |
| `frontend.md` | UI component standards, accessibility, performance | `frontend/**` |
| `[domain].md` | Domain terminology, data sources, assumptions | All files |
| `security.md` | Security review triggers and process | All files |

<!-- Tip: Use path-scoped rules for large codebases. Claude only loads rules
     matching the files you're working on, keeping context focused.

     Example frontmatter for a scoped rule file:
     ---
     paths:
       - "backend/**"
     ---
-->

---

## 7. Quick Reference

### Project Structure

```
[project-name]/
├── [top-level directories with brief annotations]
├── docs/
│   ├── DECISIONS.md        # Architectural Decision Records
│   └── LEARNINGS.md        # Technical gotchas by subsystem
├── STATUS.md               # Current state, recent sessions, roadmap
└── CLAUDE.md               # This file
```

### Common Commands

```bash
# Start development
[command to start dev environment]

# Run tests
[command to run test suite]

# Run linter / type checker
[command to lint or type-check]

# Database migrations (if applicable)
[command to run migrations]
```

### Key Constants

<!-- List the magic numbers, thresholds, and configuration values that appear
     throughout the codebase. This prevents Claude from guessing wrong defaults. -->

```
[List important constants, thresholds, or config values that Claude should know about.
 Delete this section if not applicable.]
```

### Dev Environment

<!-- How to get from zero to running. Include any gotchas (ports, env vars, seed data). -->

- **Prerequisites:** [e.g., Python 3.12+, Node 18+, PostgreSQL 14+]
- **Setup:** [e.g., `cp .env.example .env && docker-compose up`]
- **URL:** [e.g., http://localhost:3000 (frontend), http://localhost:8000 (API)]
- **Test credentials:** [e.g., dev@example.com / devpass123]

### Git Branching Strategy

<!-- Define your branching model so Claude creates branches and PRs correctly. -->

**Model:** [e.g., GitHub Flow, GitFlow, trunk-based]

- `main` — stable, always deployable
- `feature/<description>` — short-lived feature branches
- `fix/<description>` — bug fix branches
- Never force-push to `main`

---

## 8. Project Memory System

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

---

## 9. Agent Invocation Rules

<!-- If you use specialized Claude Code agents (custom or built-in), define when
     to invoke them here. Delete this section if you don't use agents. -->

### Philosophy

When there is indecision about whether to consult an agent, **invoke the agent**.
The cost of a missed consultation exceeds the cost of an unnecessary one.

### Invocation Triggers

| Agent | Invoke When | Examples |
|-------|-------------|----------|
| software-security-architect | Auth, credentials, user input, external APIs | Login changes, API key storage, webhooks |
| database-architect | Schema design, migrations, query optimization | New tables, indexes, N+1 fixes |
| principal-ui-ux-designer | New UI components, layout, accessibility | Modals, tables, charts, empty states |
| cloud-infra-architect | Deployment, CI/CD, env management | Dockerfiles, GitHub Actions, secrets |
| production-readiness | Env config, deployment prep, first-run setup | .env changes, pre-release checklist |
| [domain-specific agent] | [Domain-specific triggers] | [Domain-specific examples] |

### Protocol

1. **Pre-implementation:** Invoke before writing code in a triggered domain.
2. **Post-implementation:** Invoke after completing work for validation.
3. **Multi-agent:** When work spans domains, invoke sequentially (e.g., DB -> security -> UI).
4. **Default to invoke:** If uncertain, invoke. The default is to consult, not skip.

---

<!--
  CUSTOMIZATION GUIDE
  ===================

  This template captures patterns refined over 139+ development sessions on a
  production application. Here's how to adapt it:

  WHAT TO FILL IN FIRST (high impact):
  - Section 1: Purpose, scope, and critical distinction
  - Section 3: Hard constraints (your project's absolute rules)
  - Section 7: Project structure and common commands
  - Section 8: Already complete if using claude-session-memory-kit

  WHAT TO ADD AS YOUR PROJECT GROWS:
  - Section 5: Domain rules emerge as you build business logic
  - Section 6: Modular rules make sense once you have 3+ rule categories
  - Section 9: Agent rules matter once you're using custom agents

  WHAT TO KEEP SHORT:
  - Hard constraints: 5-8 items max. More dilutes their impact.
  - Key constants: Only values Claude would otherwise guess wrong.
  - File structure: Top 2 levels only. Claude can explore deeper.

  WHAT TO PUT ELSEWHERE:
  - Coding style preferences → ~/.claude/CLAUDE.md (global, applies to all projects)
  - Detailed domain rules → .claude/rules/ (scoped, loaded only when relevant)
  - Session state → STATUS.md (managed by /session-start and /update-progress)
  - Architecture decisions → docs/DECISIONS.md (managed by /update-progress)
  - Technical gotchas → docs/LEARNINGS.md (managed by /update-progress)

  KEY LEARNINGS BAKED INTO THIS STRUCTURE:
  - "Never violate" rules prevent the most expensive mistakes
  - "Always do" directives prevent recurring omissions
  - Modular rules keep context focused (Claude loads less, performs better)
  - Quick Reference eliminates repeated "how do I run tests?" questions
  - Memory system section ensures session continuity
  - Agent rules prevent skipped consultations in specialized domains
  - Line budgets on memory files prevent context window bloat
  - Critical distinction prevents the single most common misuse
-->

**End of CLAUDE.md**

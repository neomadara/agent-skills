---
name: spec-driven-tdd
description: >-
  Spec-Driven Development + strict TDD workflow with traceable specs/ folders,
  master specs/README.md index, and AGENTS.md documentation. Activate whenever
  the user wants to start, plan, implement, or close a feature, bugfix, or
  refactor using specs and TDD, or when initializing this workflow in a new
  repository.
---

# Spec-Driven Development + TDD Workflow (`spec-driven-tdd`)

This skill enforces a disciplined, traceable engineering workflow where every feature, bugfix, or refactor is declared in `specs/`, implemented with strict TDD, and explicitly closed upon verification.

---

## 1. Repository Bootstrap (First Time in a Project)

If the repository does not yet have `specs/README.md` or `AGENTS.md`:

1. Create `specs/README.md` using [specs-readme-template.md](./resources/specs-readme-template.md).
2. Create `AGENTS.md` at the repository root using [agents-md-template.md](./resources/agents-md-template.md) so future AI sessions automatically follow this workflow.
3. If there is an existing loose plan document (e.g., `PLAN_*.md`), migrate it into `specs/001-<short-name>/SPEC.md`, mark it `CLOSED ✅` if already done (or `IN_PROGRESS 🚧`), and register it in `specs/README.md`.

---

## 2. Starting Any New Feature, Bugfix, or Refactor

Before writing production code:

1. **Read the history first:** Open `specs/README.md` to see closed and active specs and determine the next sequential number (`NNN`, zero-padded to 3 digits: `001`, `002`, `003`, ...).
2. **Create the spec folder:** `specs/NNN-short-kebab-name/SPEC.md` using [spec-template.md](./resources/spec-template.md).
   - Set initial status to `DRAFT 📝` (when only planning) or `IN_PROGRESS 🚧` (when approved to start implementation).
   - Define: Objective, Technical Design, TDD Test Plan, and Acceptance Criteria checklist.
3. **Register in the index:** Add the new row to the master table in `specs/README.md` with the matching status.
4. **Confirm the plan:** Present the concise plan to the user and wait for confirmation before coding (unless the user explicitly asked to implement immediately).

---

## 3. Strict TDD Implementation Loop

For every behavioral unit in the spec's TDD plan:

1. **🔴 RED:** Write the unit/integration test first (`*_test.go`, `*.test.ts`, `test_*.py`, etc.). Run the test suite to verify it fails for the right reason (missing symbol or assertion failure).
2. **🟢 GREEN:** Write the minimal production code required to make the test pass. Re-run the test suite and confirm `PASS`.
3. **🔵 REFACTOR:** Clean up duplication or improve clarity while keeping all tests green.

### Verification Rules
- Never skip running the full test suite and linter/static check (e.g., `go vet ./... && go test ./...`, `npm run build`, `pytest`, etc.) before closing a spec.
- Preserve backward compatibility with existing public endpoints, contracts, and tests unless the spec explicitly declares a breaking change.

---

## 4. Closing a Spec & Documentation

Only after all tests pass, builds succeed, and acceptance criteria are verified:

1. Check off all items (`[x]`) in `specs/NNN-*/SPEC.md`.
2. Update the header of `specs/NNN-*/SPEC.md`:
   - `Estado: CLOSED ✅`
   - Add `Fecha de cierre: YYYY-MM-DD`
3. Update the corresponding row in `specs/README.md` to `CLOSED ✅`.
4. Keep user-facing docs (`README.md`, integration manuals, `.env.example`) in sync if new env vars, endpoints, or build steps were introduced.
5. Commit with a clear conventional commit message referencing the spec (e.g., `feat(dashboard): add auto-refresh (Spec 004)`).

---

## Templates

- Master index: [resources/specs-readme-template.md](./resources/specs-readme-template.md)
- Spec document: [resources/spec-template.md](./resources/spec-template.md)
- AI rules file: [resources/agents-md-template.md](./resources/agents-md-template.md)

# Superpowers Artifact Root Migration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make `./.superpowers/` the canonical repo-local home for Superpowers specs, plans, and similar reference material while requiring `.gitignore` coverage for both `/.superpowers/*` and `/.worktrees/*`.

**Architecture:** Update the behavior-shaping skills and prompt templates that currently teach `docs/superpowers/...`, then update the tests and docs that enforce those paths so the suite and public guidance match the new hidden artifact root. Keep worktrees at `./.worktrees/`, but strengthen setup guidance so repo `.gitignore` entries are treated as required when Superpowers is used in a repository.

**Tech Stack:** Markdown skills/docs, shell test fixtures, repo search-based verification

---

### Task 1: Migrate behavior-shaping path defaults

**Files:**
- Modify: `skills/brainstorming/SKILL.md`
- Modify: `skills/brainstorming/spec-document-reviewer-prompt.md`
- Modify: `skills/writing-plans/SKILL.md`
- Modify: `skills/subagent-driven-development/SKILL.md`
- Modify: `skills/requesting-code-review/SKILL.md`

- [ ] **Step 1: Replace the default spec path in brainstorming**

Update the default save location and review-gate references in `skills/brainstorming/SKILL.md` from `docs/superpowers/specs/...` to `./.superpowers/specs/...`, keeping the existing “user preferences override this default” language intact.

- [ ] **Step 2: Replace the default plan path in writing-plans**

Update `skills/writing-plans/SKILL.md` so it saves plans to `./.superpowers/plans/YYYY-MM-DD-<feature-name>.md` and updates the execution handoff text to the same path.

- [ ] **Step 3: Update downstream example references**

Update `skills/subagent-driven-development/SKILL.md`, `skills/requesting-code-review/SKILL.md`, and `skills/brainstorming/spec-document-reviewer-prompt.md` so all embedded example references use `./.superpowers/specs/...` or `./.superpowers/plans/...` instead of `docs/superpowers/...`.

- [ ] **Step 4: Verify old defaults are gone from active skills**

Run: `rg -n "docs/superpowers/specs|docs/superpowers/plans|docs/superpowers/fork-skill-sources\.md" skills`

Expected: no matches that still present those paths as active defaults in the edited files

### Task 2: Add repo ignore guidance for Superpowers artifact roots

**Files:**
- Modify: `skills/using-git-worktrees/SKILL.md`
- Modify: `skills/brainstorming/SKILL.md`
- Modify: `skills/writing-plans/SKILL.md`

- [ ] **Step 1: Strengthen setup guidance around `.gitignore`**

Update the relevant skills so they instruct the agent to ensure repo `.gitignore` contains:

```gitignore
/.superpowers/*
/.worktrees/*
```

The wording should specify:
- create `.gitignore` if it does not exist
- append only missing entries if it does exist
- stop and ask the user if the file cannot be updated safely

- [ ] **Step 2: Keep worktree path unchanged while broadening the rationale**

Update `skills/using-git-worktrees/SKILL.md` so worktrees remain under `./.worktrees/`, but the ignore guidance explicitly aligns with the broader repo artifact policy instead of only checking whatever directory happens to exist.

- [ ] **Step 3: Verify ignore entries are documented consistently**

Run: `rg -n "\.superpowers/\*|\.worktrees/\*|gitignore" skills/brainstorming/SKILL.md skills/writing-plans/SKILL.md skills/using-git-worktrees/SKILL.md`

Expected: matching lines in all three files with no contradictory guidance

### Task 3: Update tests, prompts, and fixtures to the hidden artifact root

**Files:**
- Modify: `tests/explicit-skill-requests/run-test.sh`
- Modify: `tests/explicit-skill-requests/run-multiturn-test.sh`
- Modify: `tests/explicit-skill-requests/run-claude-describes-sdd.sh`
- Modify: `tests/explicit-skill-requests/run-haiku-test.sh`
- Modify: `tests/explicit-skill-requests/run-extended-multiturn-test.sh`
- Modify: `tests/explicit-skill-requests/prompts/action-oriented.txt`
- Modify: `tests/explicit-skill-requests/prompts/after-planning-flow.txt`
- Modify: `tests/explicit-skill-requests/prompts/claude-suggested-it.txt`
- Modify: `tests/explicit-skill-requests/prompts/i-know-what-sdd-means.txt`
- Modify: `tests/explicit-skill-requests/prompts/mid-conversation-execute-plan.txt`
- Modify: `tests/explicit-skill-requests/prompts/skip-formalities.txt`
- Modify: `tests/skill-triggering/prompts/executing-plans.txt`
- Modify: `tests/claude-code/test-helpers.sh`
- Modify: `tests/claude-code/test-document-review-system.sh`
- Modify: `tests/claude-code/test-subagent-driven-development-integration.sh`

- [ ] **Step 1: Update fixture directories and seeded files**

Change shell fixtures so they create and write plan/spec files under `./.superpowers/plans` and `./.superpowers/specs`.

- [ ] **Step 2: Update prompt fixtures**

Replace all user-facing prompt references from `docs/superpowers/...` to `./.superpowers/...`.

- [ ] **Step 3: Verify fixture path migration**

Run: `rg -n "docs/superpowers/specs|docs/superpowers/plans" tests/explicit-skill-requests tests/skill-triggering tests/claude-code`

Expected: no matches

### Task 4: Update supporting docs and repo-local examples

**Files:**
- Modify: `README.md`
- Modify: `RELEASE-NOTES.md`
- Modify: `docs/superpowers/plans/2026-04-13-local-fork-skill-and-agent-extension.md`
- Modify: `docs/superpowers/specs/2026-04-13-local-fork-skill-and-agent-extension-design.md`
- Modify: `docs/superpowers/plans/2026-03-11-zero-dep-brainstorm-server.md`
- Modify: `docs/superpowers/plans/2026-03-23-codex-app-compatibility.md`
- Modify: `docs/superpowers/plans/2026-02-19-visual-brainstorming-refactor.md`
- Modify: `docs/superpowers/plans/2026-01-22-document-review-system.md`

- [ ] **Step 1: Update public docs that state the defaults**

Change `README.md` and `RELEASE-NOTES.md` so they describe the new `./.superpowers/...` default locations.

- [ ] **Step 2: Update internal planning/spec docs that would mislead future edits**

Adjust the listed internal docs so their references to the old default locations point to `./.superpowers/...` where they are describing canonical Superpowers output locations.

- [ ] **Step 3: Verify old canonical doc references are removed from active guidance**

Run: `rg -n "docs/superpowers/specs|docs/superpowers/plans|docs/superpowers/fork-skill-sources\.md" README.md RELEASE-NOTES.md docs/superpowers`

Expected: only acceptable historical/contextual mentions remain, not current defaults or instructions

### Task 5: Run targeted verification and correct any misses

**Files:**
- Modify only if verification exposes misses in the files above

- [ ] **Step 1: Re-scan the repo for canonical-path regressions**

Run: `rg -n "docs/superpowers/specs|docs/superpowers/plans|docs/superpowers/fork-skill-sources\.md" .`

Expected: only intentional historical references or the migration spec itself remain

- [ ] **Step 2: Run targeted tests**

Run:

```bash
bash tests/claude-code/test-document-review-system.sh
bash tests/explicit-skill-requests/run-test.sh subagent-driven-development tests/explicit-skill-requests/prompts/mid-conversation-execute-plan.txt 3
bash tests/claude-code/test-subagent-driven-development-integration.sh
```

Expected: each command completes successfully and the tested prompts/fixtures use `./.superpowers/...`

- [ ] **Step 3: Fix any failures minimally and re-run affected checks**

If a verification command fails because a reference or assertion still expects `docs/superpowers/...`, update the smallest relevant file and re-run only the affected verification command until it passes.

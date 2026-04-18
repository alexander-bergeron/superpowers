# Superpowers Artifact Root Migration Design

Move all repo-local Superpowers-generated reference material into a single hidden directory so projects do not get polluted with visible `docs/superpowers/...` output and can ignore Superpowers artifacts with a small, predictable `.gitignore` surface.

## Goals

1. Make `./.superpowers/` the canonical repo-local root for Superpowers-generated specs, plans, and similar reference material.
2. Keep worktrees at `./.worktrees/` with no path migration.
3. Require `.gitignore` coverage for both `/.superpowers/*` and `/.worktrees/*` whenever Superpowers is used in a repository.
4. Update user-facing instructions, examples, prompts, and tests so the enforced behavior matches the new convention.

## Non-Goals

- Moving worktrees under `./.superpowers/`
- Introducing a configurable artifact-root abstraction
- Preserving `docs/superpowers/...` as a parallel or legacy default

## Current Problem

The repo currently teaches multiple repo-local output locations that create visible clutter and force users to remember several ignore rules:

- Specs: `docs/superpowers/specs/...`
- Plans: `docs/superpowers/plans/...`
- Reference material: `docs/superpowers/fork-skill-sources.md`
- Worktrees: `.worktrees/` or `worktrees/`

This makes Superpowers output harder to ignore cleanly and increases the chance that generated planning artifacts end up committed accidentally.

## Decision

Adopt option 1: hard-switch all repo-local Superpowers reference artifacts to `./.superpowers/...`.

Canonical locations after the change:

- Specs: `./.superpowers/specs/YYYY-MM-DD-<topic>-design.md`
- Plans: `./.superpowers/plans/YYYY-MM-DD-<feature-name>.md`
- Similar repo-local reference docs: `./.superpowers/<artifact>.md`
- Worktrees remain: `./.worktrees/<branch-name>`

## Architecture

### Artifact Root

Treat `./.superpowers/` as the canonical in-repo root for any Superpowers-generated documentation or reference material that exists to support the workflow rather than the product.

This includes:

- Brainstorming output specs
- Writing-plans output plans
- Repo-local ledgers or source-attribution files created for Superpowers workflows
- Example paths in related workflow skills and prompt templates

This does not include:

- Core plugin files stored in the Superpowers repo itself
- User-global config under home directories
- Worktrees

### Gitignore Policy

When Superpowers is used in a repository and intends to write repo-local artifacts or create project-local worktrees, it should ensure the repository `.gitignore` contains both of these entries:

- `/.superpowers/*`
- `/.worktrees/*`

Behavior:

1. If `.gitignore` exists, append only missing entries.
2. If `.gitignore` does not exist, create it with those entries.
3. If both entries are already present, leave the file untouched.
4. If `.gitignore` cannot be updated safely, stop and ask the user instead of creating unignored repo-local artifacts.

This makes ignore behavior predictable and avoids relying on users to infer setup from scattered worktree-specific instructions.

## Affected Instruction Surfaces

### Behavior-Shaping Skills and Templates

These files currently encode or exemplify repo-local artifact paths and should be updated to the new canonical root:

- `skills/brainstorming/SKILL.md`
- `skills/brainstorming/spec-document-reviewer-prompt.md`
- `skills/writing-plans/SKILL.md`
- `skills/subagent-driven-development/SKILL.md`
- `skills/requesting-code-review/SKILL.md`

### Tests and Fixtures

These tests currently create, read, or mention `docs/superpowers/...` paths and should be updated so the suite verifies the new behavior:

- `tests/explicit-skill-requests/run-test.sh`
- `tests/explicit-skill-requests/run-multiturn-test.sh`
- `tests/explicit-skill-requests/run-claude-describes-sdd.sh`
- `tests/explicit-skill-requests/run-haiku-test.sh`
- `tests/explicit-skill-requests/run-extended-multiturn-test.sh`
- `tests/explicit-skill-requests/prompts/action-oriented.txt`
- `tests/explicit-skill-requests/prompts/after-planning-flow.txt`
- `tests/explicit-skill-requests/prompts/claude-suggested-it.txt`
- `tests/explicit-skill-requests/prompts/i-know-what-sdd-means.txt`
- `tests/explicit-skill-requests/prompts/mid-conversation-execute-plan.txt`
- `tests/explicit-skill-requests/prompts/skip-formalities.txt`
- `tests/skill-triggering/prompts/executing-plans.txt`
- `tests/claude-code/test-helpers.sh`
- `tests/claude-code/test-document-review-system.sh`
- `tests/claude-code/test-subagent-driven-development-integration.sh`

### Repo Docs and Existing Internal Planning Docs

These are not necessarily behavior-shaping at runtime, but they publicly document or exemplify the old convention and should be updated for consistency where appropriate:

- `README.md`
- `RELEASE-NOTES.md`
- existing internal docs under `docs/superpowers/` that describe current spec/plan paths

## Detailed Behavior Changes

### Brainstorming

- Write validated specs to `./.superpowers/specs/YYYY-MM-DD-<topic>-design.md`
- Keep the existing rule that user preferences override the default location
- Update the user review gate language to reference the new path

### Writing Plans

- Save plans to `./.superpowers/plans/YYYY-MM-DD-<feature-name>.md`
- Update handoff text so execution options point to the new path
- Keep the existing override rule when the user specifies a different plan location

### Downstream Workflow References

- Update example plan/spec paths in `subagent-driven-development`, `requesting-code-review`, and related prompt templates so downstream skills reinforce the same convention instead of teaching mixed paths

### Repo-Local Reference Material

- Move any instruction that currently creates repo-local Superpowers reference docs like `docs/superpowers/fork-skill-sources.md` to `./.superpowers/fork-skill-sources.md`

## Error Handling

Superpowers should not create unignored repo-local artifacts by default.

If a workflow reaches the point of needing `./.superpowers/...` or `./.worktrees/...` and the ignore state cannot be established safely, the agent should stop and tell the user what blocked it.

This is stricter than the current worktree-only guidance because the problem is broader than worktrees: the same pollution risk exists for specs, plans, and other workflow documents.

## Testing Strategy

Verification should cover three levels:

1. Search-based verification
- Confirm no active user-facing references remain to:
- `docs/superpowers/specs/`
- `docs/superpowers/plans/`
- `docs/superpowers/fork-skill-sources.md`

2. Fixture and prompt verification
- Update tests and prompts that seed or reference plan/spec files so they use `./.superpowers/...`

3. Targeted behavioral verification
- Run the relevant tests for explicit skill requests, document review, and subagent-driven-development integration
- Confirm they now create/read `.superpowers` paths successfully

## Risks and Mitigations

1. Incomplete path migration
- Mitigation: repo-wide search for old canonical paths before finishing

2. Mixed conventions in examples and tests
- Mitigation: update both behavior-shaping skills and the fixtures that assert behavior

3. Overly aggressive docs cleanup
- Mitigation: make surgical changes to active guidance and directly related historical notes only where they would otherwise mislead users

4. `.gitignore` duplication or churn
- Mitigation: append only missing lines and leave existing entries untouched

## Success Criteria

- Active skills instruct agents to write repo-local artifacts under `./.superpowers/...`
- Worktree guidance remains `./.worktrees/...`
- Superpowers guidance requires `.gitignore` entries for both `/.superpowers/*` and `/.worktrees/*`
- Relevant tests and prompts use the new hidden artifact root
- No active user-facing instructions still recommend `docs/superpowers/specs/...`, `docs/superpowers/plans/...`, or `docs/superpowers/fork-skill-sources.md` as defaults

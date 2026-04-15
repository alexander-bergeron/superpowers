# Local Fork Skill and Agent Extension Strategy

Add curated third-party skills, introduce an Obsidian-focused agent, and migrate OpenCode to run directly from this local fork while preserving the core superpowers workflow discipline.

## Goals

1. Add new skills from MIT-licensed sources and adapt them to superpowers conventions:
   - `caveman`
   - `grill-me`
   - Karpathy guidelines skill
   - Obsidian-focused skills
2. Integrate Karpathy guidelines as a cross-cutting development philosophy, not just an optional one-off skill.
3. Add an Obsidian-focused agent for wiki/vault maintenance workflows.
4. Run OpenCode against the local fork (not remote git plugin) so changes are immediately testable.
5. Keep the base process stack intact (`using-superpowers`, `brainstorming`, `writing-plans`, TDD/debugging workflows).

## Non-Goals

- Upstreaming this full set of changes to `obra/superpowers`.
- Rewriting existing core skill voice/style wholesale.
- Replacing existing superpowers process skills with Karpathy content.
- Building Obsidian plugin code; this is prompt/skill/agent behavior only.

## Source Inputs and Licensing

All listed sources are MIT licensed per user confirmation.

| Skill Area | Source |
|---|---|
| caveman | `https://github.com/JuliusBrussee/caveman` |
| grill-me | `https://github.com/mattpocock/skills/tree/main/grill-me` |
| karpathy-guidelines | `https://github.com/forrestchang/andrej-karpathy-skills/tree/main` |
| obsidian skills | `https://github.com/kepano/obsidian-skills/tree/main/skills` |
| obsidian canvas skill | `https://github.com/davisbuilds/dojo/tree/main/skills/obsidian-canvas` |

## Philosophy Alignment Assessment

### What aligns with superpowers philosophy

- `caveman`: communication compression mode that can improve signal density when used intentionally.
- `grill-me`: deep requirement interrogation; aligns with rigor and anti-rationalization goals.
- Karpathy principles (simplicity, explicit assumptions, surgical edits, verifiable outcomes): strongly aligned with existing superpowers values.

### What is intentionally fork-specific

- Obsidian skills and Obsidian-focused agent are domain/tool-specific and intentionally local-fork scoped.
- They should be clearly labeled and trigger only in Obsidian contexts to avoid behavior bleed into general software work.

## Design Overview

Use a layered model:

1. **Core process layer (unchanged):** existing superpowers workflow skills continue to govern process.
2. **Cross-cutting philosophy layer:** `karpathy-guidelines` is invoked as required background in code-writing/review flows.
3. **General extension layer:** `caveman`, `grill-me` available as optional supplemental skills.
4. **Domain extension layer:** Obsidian skills + Obsidian agent, explicitly scoped by trigger text and naming.

This preserves superpowers process integrity while allowing fast local customization.

## Karpathy Integration (Cross-Cutting)

### Canonical source

- `skills/karpathy-guidelines/SKILL.md` is the single source of truth.

### Why single-source works long term

- Other workflows reference this skill rather than duplicating its text.
- Future policy changes happen in one place, then automatically propagate through those references.
- Review criteria can reference the same canonical rules to catch drift.

### Integration points

Update these skills to require/background-load Karpathy guidance in relevant coding phases:

- `skills/using-superpowers/SKILL.md`
- `skills/test-driven-development/SKILL.md`
- `skills/systematic-debugging/SKILL.md`
- `skills/writing-plans/SKILL.md`
- `skills/executing-plans/SKILL.md`
- `skills/subagent-driven-development/SKILL.md`

Add review backstop updates:

- `agents/code-reviewer.md`
- `skills/requesting-code-review/code-reviewer.md`

Backstop intent: even if invocation ordering is imperfect, final review still checks for overengineering, unnecessary refactors, hidden assumptions, and weak verification criteria.

## Obsidian Extension Design

### Skills

Add domain-specific skills with explicit Obsidian trigger language:

- `skills/obsidian-markdown/SKILL.md`
- `skills/obsidian-canvas/SKILL.md`
- `skills/obsidian-wiki-maintenance/SKILL.md` (new synthesis skill)

Skill boundaries:

- Only activate for Obsidian notes/vault/canvas/wiki tasks.
- Do not activate for general markdown, generic JSON, or unrelated software tasks.

### Agent

Add an Obsidian-focused subagent:

- `agents/obsidian-wiki-maintainer.md`

Responsibilities:

- Vault structure hygiene
- Wikilink and backlink consistency
- Metadata/frontmatter conventions
- Canvas-note coherence
- Long-term wiki maintainability checks

## OpenCode Local Plugin Migration Design

### Target state

OpenCode runs from local fork content immediately, without remote plugin fetch.

### Mechanism

- Set `OPENCODE_CONFIG_DIR` to this repo's `.opencode` directory.
- Let OpenCode auto-load local plugins from `.opencode/plugins/`.
- Keep using `.opencode/plugins/superpowers.js` as bootstrap/registration hook.

### Agent availability in OpenCode

Current plugin auto-registers skills path but not agent files. To support extended agents cleanly in OpenCode, add agent registration in plugin config hook:

- Read `agents/*.md`
- Parse frontmatter + body
- Inject into `config.agent` as namespaced subagents, e.g. `superpowers:code-reviewer`, `superpowers:obsidian-wiki-maintainer`
- Skip invalid or conflicting entries rather than failing startup

This avoids duplicating agent definitions into `.opencode/agents/` and keeps `agents/` as canonical.

## Skill Intake and Curation Pipeline

For each imported skill:

1. **Capture source metadata:** URL + source commit SHA + attribution record.
2. **Normalize structure:** frontmatter format, `Use when` trigger description, superpowers tool mapping language.
3. **Safety tuning:** tighten descriptions to avoid accidental triggering.
4. **Pressure checks:** one positive trigger and one negative trigger test.

Record source metadata in:

- `docs/superpowers/fork-skill-sources.md`

## Planned File Changes

### New files

- `skills/caveman/SKILL.md`
- `skills/grill-me/SKILL.md`
- `skills/karpathy-guidelines/SKILL.md`
- `skills/obsidian-markdown/SKILL.md`
- `skills/obsidian-canvas/SKILL.md`
- `skills/obsidian-wiki-maintenance/SKILL.md`
- `agents/obsidian-wiki-maintainer.md`
- `docs/superpowers/fork-skill-sources.md`

### Modified files

- `skills/using-superpowers/SKILL.md`
- `skills/test-driven-development/SKILL.md`
- `skills/systematic-debugging/SKILL.md`
- `skills/writing-plans/SKILL.md`
- `skills/executing-plans/SKILL.md`
- `skills/subagent-driven-development/SKILL.md`
- `skills/requesting-code-review/code-reviewer.md`
- `agents/code-reviewer.md`
- `.opencode/plugins/superpowers.js`
- `.opencode/INSTALL.md`
- `docs/README.opencode.md`
- `README.md`

## Risks and Mitigations

1. **Over-triggering of domain skills**
   - Mitigation: explicit Obsidian-only trigger text and strict boundaries.

2. **Prompt philosophy conflict (Karpathy vs existing wording)**
   - Mitigation: reference Karpathy as additive guardrails; do not replace tuned red-flag/rationalization content.

3. **OpenCode agent injection fragility**
   - Mitigation: defensive parsing, skip-bad-entry behavior, and explicit verification tests.

4. **Maintenance drift across imported content**
   - Mitigation: canonical source inventory + adaptation notes in `fork-skill-sources.md`.

## Validation Plan

1. Skill discovery checks in OpenCode list output for all new skills.
2. Trigger correctness checks:
   - Positive and negative prompts for each new skill family.
3. Karpathy integration checks:
   - Confirm required/background invocation appears in selected process skills.
4. Agent availability checks:
   - Confirm `superpowers:code-reviewer` and `superpowers:obsidian-wiki-maintainer` are invokable.
5. Local plugin migration checks:
   - Confirm OpenCode loads from local config dir and no remote superpowers plugin is required.

## Rollout Sequence

1. Add skills + attribution inventory
2. Integrate Karpathy references across process/review stack
3. Add Obsidian agent
4. Extend OpenCode plugin for agent registration
5. Update docs and local migration instructions
6. Validate behavior end-to-end in OpenCode

## Success Criteria

- New skills are discoverable and trigger only in intended contexts.
- Karpathy principles are consistently applied across coding workflows via one canonical skill.
- Obsidian agent is available and constrained to vault/wiki maintenance tasks.
- OpenCode runs against local fork content (skills + agents + bootstrap behavior) without remote dependency.

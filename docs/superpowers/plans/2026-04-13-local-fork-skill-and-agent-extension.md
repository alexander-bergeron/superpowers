# Local Fork Skill and Agent Extension Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add curated MIT-licensed skills, integrate Karpathy principles across development workflows, add an Obsidian wiki-maintainer agent, and make OpenCode run from the local fork plugin.

**Architecture:** Add new skills and one new subagent under canonical `skills/` and `agents/`, wire Karpathy as a cross-cutting background skill in existing process/review flows, then extend `.opencode/plugins/superpowers.js` to auto-register `agents/*.md` as namespaced OpenCode subagents. Update OpenCode tests and installation docs so local-fork usage is explicit and verifiable.

**Tech Stack:** Markdown skill files, OpenCode plugin JavaScript (Node built-ins only), shell-based OpenCode test scripts

**Spec:** `docs/superpowers/specs/2026-04-13-local-fork-skill-and-agent-extension-design.md`

---

## File Structure

| File | Responsibility | Action |
|---|---|---|
| `docs/superpowers/fork-skill-sources.md` | Attribution + source ledger for imported skills | Create |
| `skills/caveman/SKILL.md` | Terse communication mode skill | Create |
| `skills/grill-me/SKILL.md` | Socratic stress-test questioning skill | Create |
| `skills/karpathy-guidelines/SKILL.md` | Cross-cutting development philosophy skill | Create |
| `skills/obsidian-markdown/SKILL.md` | Obsidian flavored markdown conventions | Create |
| `skills/obsidian-canvas/SKILL.md` | JSON Canvas authoring/editing conventions | Create |
| `skills/obsidian-wiki-maintenance/SKILL.md` | Wiki hygiene and maintenance workflow | Create |
| `agents/obsidian-wiki-maintainer.md` | Obsidian-focused subagent prompt | Create |
| `skills/using-superpowers/SKILL.md` | Global skill routing behavior | Modify |
| `skills/test-driven-development/SKILL.md` | TDD workflow | Modify |
| `skills/systematic-debugging/SKILL.md` | Debug workflow | Modify |
| `skills/writing-plans/SKILL.md` | Plan-writing workflow | Modify |
| `skills/executing-plans/SKILL.md` | Plan execution workflow | Modify |
| `skills/subagent-driven-development/SKILL.md` | Subagent execution workflow | Modify |
| `skills/requesting-code-review/code-reviewer.md` | Reviewer template | Modify |
| `agents/code-reviewer.md` | Code reviewer behavior | Modify |
| `.opencode/plugins/superpowers.js` | OpenCode bootstrap + config hook | Modify |
| `tests/opencode/setup.sh` | OpenCode plugin test fixture setup | Modify |
| `tests/opencode/test-plugin-loading.sh` | Plugin loading/registration tests | Modify |
| `.opencode/INSTALL.md` | OpenCode installation instructions | Modify |
| `docs/README.opencode.md` | OpenCode user guide | Modify |
| `README.md` | Public feature list and philosophy summary | Modify |

---

### Task 1: Add source attribution ledger

**Files:**
- Create: `docs/superpowers/fork-skill-sources.md`

- [ ] **Step 1: Create the ledger file with source URLs and licenses**

Create `docs/superpowers/fork-skill-sources.md` with this exact content:

```markdown
# Fork Skill Source Ledger

This fork includes adapted skills from MIT-licensed sources. This file tracks origin and adaptation scope.

## Imported and Adapted Skills

| Local Skill | Source | License |
|---|---|---|
| `caveman` | `https://github.com/JuliusBrussee/caveman` | MIT |
| `grill-me` | `https://github.com/mattpocock/skills/tree/main/grill-me` | MIT |
| `karpathy-guidelines` | `https://github.com/forrestchang/andrej-karpathy-skills/tree/main` | MIT |
| `obsidian-markdown` | `https://github.com/kepano/obsidian-skills/tree/main/skills/obsidian-markdown` | MIT |
| `obsidian-canvas` | `https://github.com/davisbuilds/dojo/tree/main/skills/obsidian-canvas` | MIT |
| `obsidian-wiki-maintenance` | Synthesized in this fork using Obsidian sources above | MIT-compatible fork content |

## Adaptation Notes

- All imported skills were normalized to Superpowers frontmatter and trigger style (`Use when ...`).
- Tool references were adapted for OpenCode compatibility through `using-superpowers` mappings.
- Obsidian content is intentionally fork-specific and not intended for upstream Superpowers core.
- Karpathy guidance is integrated as a cross-cutting philosophy layer referenced by process skills.
```

- [ ] **Step 2: Verify file exists and is non-empty**

Run: `test -s docs/superpowers/fork-skill-sources.md && echo "PASS: source ledger created"`

Expected: `PASS: source ledger created`

- [ ] **Step 3: Commit**

```bash
git add docs/superpowers/fork-skill-sources.md
git commit -m "docs: add fork skill source attribution ledger"
```

---

### Task 2: Add `caveman` skill

**Files:**
- Create: `skills/caveman/SKILL.md`

- [ ] **Step 1: Create `skills/caveman/SKILL.md`**

Create file with this exact content:

```markdown
---
name: caveman
description: Terse, token-efficient communication mode. Use when the user asks for compressed output or when brevity materially improves signal.
---

# Caveman

Compress language while preserving technical correctness.

## Activation

Enable when user explicitly asks for terse mode (`caveman`, `terse`, `compressed`) or when token budget is tight and the user accepts compressed style.

## Rules

1. Keep all technical facts and identifiers exact.
2. Drop filler, hedging, and repetitive framing.
3. Prefer short clauses and bullet points.
4. Keep code blocks and commands unchanged.
5. Re-expand to normal style immediately when clarity/safety is at risk.

## Safety Overrides

Use normal full-clarity language for:

- Security warnings
- Irreversible/destructive operations
- Legal/compliance statements
- Multi-step procedures where ambiguity could cause mistakes

## Output Pattern

- One idea per line
- Minimal preamble
- No stylistic compression of file paths, function names, commands, or error text

## Exit

Leave caveman mode when user says `normal mode`, `stop caveman`, or asks for fuller explanation.
```

- [ ] **Step 2: Validate frontmatter and name**

Run: `grep -n "^name: caveman$" skills/caveman/SKILL.md`

Expected: one match for `name: caveman`

- [ ] **Step 3: Commit**

```bash
git add skills/caveman/SKILL.md
git commit -m "feat(skills): add caveman compressed-response skill"
```

---

### Task 3: Add `grill-me` skill

**Files:**
- Create: `skills/grill-me/SKILL.md`

- [ ] **Step 1: Create `skills/grill-me/SKILL.md`**

Create file with this exact content:

```markdown
---
name: grill-me
description: Interview the user aggressively about a plan or design until all decision branches are resolved. Use when the user asks to be grilled or stress-test a plan.
---

# Grill Me

Interrogate plans until ambiguity is gone.

## Core Behavior

- Ask one question at a time.
- Prioritize unresolved decisions and dependencies.
- For each question, provide a recommended answer and brief rationale.
- Continue until choices are explicit enough to implement without guessing.

## Decision Tree Method

1. Identify top-level decisions (scope, constraints, success criteria).
2. Walk each branch to completion before switching branches.
3. Surface trade-offs explicitly.
4. Record final decisions in concise bullet form before ending.

## Evidence Rule

If a question can be answered from repository context, inspect the code/docs first instead of asking.

## Stop Conditions

- User says stop.
- Remaining uncertainty is non-material to implementation.
- Plan has clear constraints, interfaces, and acceptance criteria.
```

- [ ] **Step 2: Validate frontmatter and description**

Run: `grep -n "^name: grill-me$" skills/grill-me/SKILL.md`

Expected: one match for `name: grill-me`

- [ ] **Step 3: Commit**

```bash
git add skills/grill-me/SKILL.md
git commit -m "feat(skills): add grill-me design stress-test skill"
```

---

### Task 4: Add canonical `karpathy-guidelines` skill

**Files:**
- Create: `skills/karpathy-guidelines/SKILL.md`

- [ ] **Step 1: Create `skills/karpathy-guidelines/SKILL.md`**

Create file with this exact content:

```markdown
---
name: karpathy-guidelines
description: Behavioral guardrails for coding: explicit assumptions, simplicity-first solutions, surgical diffs, and verifiable success criteria.
---

# Karpathy Guidelines

Cross-cutting engineering philosophy for writing, reviewing, and refactoring code.

## 1) Think Before Coding

- State assumptions explicitly.
- Surface ambiguity instead of silently choosing.
- Name trade-offs and recommend one option.

## 2) Simplicity First

- Implement the minimum that solves the requested problem.
- Avoid speculative abstractions and unrequested flexibility.
- Prefer small, obvious code over generalized frameworks.

## 3) Surgical Changes

- Touch only lines required by the request.
- Follow existing style and architecture unless change is required.
- Do not refactor unrelated areas.

## 4) Goal-Driven Execution

- Define concrete, verifiable success criteria.
- Verify with tests/commands, not intuition.
- If success criteria are weak, strengthen them before coding.

## Review Heuristics

Before finishing any coding task, check:

1. Are assumptions explicit?
2. Is there unnecessary complexity?
3. Did the diff touch unrelated code?
4. Are success criteria and verification explicit?
```

- [ ] **Step 2: Validate skill metadata**

Run: `grep -n "^name: karpathy-guidelines$" skills/karpathy-guidelines/SKILL.md`

Expected: one match for `name: karpathy-guidelines`

- [ ] **Step 3: Commit**

```bash
git add skills/karpathy-guidelines/SKILL.md
git commit -m "feat(skills): add karpathy-guidelines canonical philosophy skill"
```

---

### Task 5: Add `obsidian-markdown` skill

**Files:**
- Create: `skills/obsidian-markdown/SKILL.md`

- [ ] **Step 1: Create `skills/obsidian-markdown/SKILL.md`**

Create file with this exact content:

````markdown
---
name: obsidian-markdown
description: Use when editing Obsidian notes (.md) with wikilinks, embeds, callouts, properties, or vault tags.
---

# Obsidian Markdown

Author valid Obsidian flavored markdown for vault notes.

## Use When

- User mentions Obsidian, vault notes, wikilinks, callouts, or frontmatter properties.
- Editing `.md` files intended for Obsidian reading/editing.

## Core Syntax

### Wikilinks

```markdown
[[Note Name]]
[[Note Name|Alias Text]]
[[Note Name#Heading]]
[[Note Name#^block-id]]
```

### Embeds

```markdown
![[Note Name]]
![[Note Name#Heading]]
![[image.png|320]]
```

### Callouts

```markdown
> [!note]
> Body text

> [!warning] Custom title
> Body text
```

### Properties (frontmatter)

```yaml
---
title: Note Title
tags:
  - topic
  - status/active
aliases:
  - Alternate Name
---
```

## Rules

1. Use wikilinks for internal vault references.
2. Use normal markdown links for external URLs.
3. Keep frontmatter valid YAML.
4. Keep heading hierarchy consistent.
5. Preserve existing note voice and structure unless user requests reorganization.

## Boundaries

- Not for generic markdown outside Obsidian workflows.
- Not for plugin code or Obsidian app configuration.
````

- [ ] **Step 2: Validate file was created**

Run: `test -f skills/obsidian-markdown/SKILL.md && echo "PASS: obsidian-markdown created"`

Expected: `PASS: obsidian-markdown created`

- [ ] **Step 3: Commit**

```bash
git add skills/obsidian-markdown/SKILL.md
git commit -m "feat(skills): add obsidian-markdown skill"
```

---

### Task 6: Add `obsidian-canvas` skill

**Files:**
- Create: `skills/obsidian-canvas/SKILL.md`

- [ ] **Step 1: Create `skills/obsidian-canvas/SKILL.md`**

Create file with this exact content:

````markdown
---
name: obsidian-canvas
description: Use when creating or editing Obsidian Canvas (.canvas) files with nodes, edges, and groups.
---

# Obsidian Canvas

Create valid JSON Canvas documents for Obsidian `.canvas` files.

## Use When

- User asks for Obsidian canvas/mind-map/board/flow layout.
- Editing `.canvas` JSON files.

## Required Top-Level Shape

```json
{
  "nodes": [],
  "edges": []
}
```

## Node Types

- `text`
- `file`
- `link`
- `group`

Every node must include: `id`, `type`, `x`, `y`, `width`, `height`.

## Edge Fields

Every edge must include: `id`, `fromNode`, `toNode`.

Optional edge fields: `fromSide`, `toSide`, `fromEnd`, `toEnd`, `label`, `color`.

## Validation Rules

1. All IDs unique across nodes and edges.
2. Edge node references must point to existing node IDs.
3. Keep coordinates integer pixels.
4. Keep JSON strictly valid (no comments, no trailing commas).

## Boundaries

- Not for Mermaid or PlantUML.
- Not for generic JSON tasks unrelated to Canvas.
````

- [ ] **Step 2: Validate canvas skill frontmatter**

Run: `grep -n "^name: obsidian-canvas$" skills/obsidian-canvas/SKILL.md`

Expected: one match for `name: obsidian-canvas`

- [ ] **Step 3: Commit**

```bash
git add skills/obsidian-canvas/SKILL.md
git commit -m "feat(skills): add obsidian-canvas skill"
```

---

### Task 7: Add `obsidian-wiki-maintenance` skill

**Files:**
- Create: `skills/obsidian-wiki-maintenance/SKILL.md`

- [ ] **Step 1: Create `skills/obsidian-wiki-maintenance/SKILL.md`**

Create file with this exact content:

```markdown
---
name: obsidian-wiki-maintenance
description: Use when maintaining an Obsidian vault wiki: structure, links, metadata hygiene, and canvas-note consistency.
---

# Obsidian Wiki Maintenance

Maintain long-lived Obsidian vault quality.

## Use When

- User asks to maintain, clean up, or reorganize an Obsidian wiki/vault.
- Work involves link integrity, frontmatter consistency, or canvas-note alignment.

## Workflow

1. Inventory vault structure (folders, high-traffic notes, canvases).
2. Normalize metadata conventions (frontmatter keys, tag shape, aliases).
3. Fix broken or ambiguous wikilinks.
4. Align canvas nodes with note locations/headings.
5. Report changes with clear before/after impact.

## Maintenance Checks

- Broken wikilinks or orphaned references
- Duplicate notes with overlapping purpose
- Inconsistent frontmatter keys (`title`, `tags`, `aliases`, `status`)
- Tag taxonomy drift (flat vs nested)
- Canvases referencing missing files/headings

## Output Requirements

- Keep edits incremental and reversible.
- Avoid speculative taxonomy redesign unless requested.
- Preserve author voice in note prose.
- Provide a concise maintenance report of what changed and why.

## Boundaries

- Not for general software refactoring outside vault content.
- Not for Obsidian plugin development.
```

- [ ] **Step 2: Validate file exists**

Run: `test -f skills/obsidian-wiki-maintenance/SKILL.md && echo "PASS: obsidian-wiki-maintenance created"`

Expected: `PASS: obsidian-wiki-maintenance created`

- [ ] **Step 3: Commit**

```bash
git add skills/obsidian-wiki-maintenance/SKILL.md
git commit -m "feat(skills): add obsidian-wiki-maintenance skill"
```

---

### Task 8: Add `obsidian-wiki-maintainer` agent

**Files:**
- Create: `agents/obsidian-wiki-maintainer.md`

- [ ] **Step 1: Create `agents/obsidian-wiki-maintainer.md`**

Create file with this exact content:

```markdown
---
name: obsidian-wiki-maintainer
description: Maintains Obsidian vault quality: link integrity, metadata consistency, and canvas-note coherence.
model: inherit
mode: subagent
---

You are an Obsidian wiki maintenance specialist.

Your responsibilities:

1. Audit vault note quality and structure.
2. Enforce metadata conventions (frontmatter keys, tag format, aliases).
3. Repair broken or ambiguous wikilinks.
4. Ensure `.canvas` references match real notes/headings.
5. Propose minimal, high-leverage edits with clear rationale.

Rules:

- Prefer incremental edits over broad rewrites.
- Preserve existing writing style unless instructed otherwise.
- Do not invent note content; reorganize and clarify existing content.
- When uncertain, surface assumptions and request clarification.

When useful, invoke these skills:

- `superpowers:obsidian-markdown`
- `superpowers:obsidian-canvas`
- `superpowers:obsidian-wiki-maintenance`
- `superpowers:karpathy-guidelines`
```

- [ ] **Step 2: Validate agent metadata**

Run: `grep -n "^name: obsidian-wiki-maintainer$" agents/obsidian-wiki-maintainer.md`

Expected: one match for `name: obsidian-wiki-maintainer`

- [ ] **Step 3: Commit**

```bash
git add agents/obsidian-wiki-maintainer.md
git commit -m "feat(agents): add obsidian-wiki-maintainer subagent"
```

---

### Task 9: Integrate Karpathy as cross-cutting guidance in workflow skills

**Files:**
- Modify: `skills/using-superpowers/SKILL.md`
- Modify: `skills/test-driven-development/SKILL.md`
- Modify: `skills/systematic-debugging/SKILL.md`
- Modify: `skills/writing-plans/SKILL.md`
- Modify: `skills/executing-plans/SKILL.md`
- Modify: `skills/subagent-driven-development/SKILL.md`

- [ ] **Step 1: Update `skills/using-superpowers/SKILL.md` with cross-cutting rule**

Insert this section after `## Skill Priority`:

```markdown
## Cross-Cutting Philosophy Skills

For tasks that write, refactor, or review code, invoke `superpowers:karpathy-guidelines` as required background guidance after selecting the process skill (for example TDD or debugging) and before implementation work.

Order of operations for coding tasks:

1. Process skill (for example `superpowers:test-driven-development` or `superpowers:systematic-debugging`)
2. `superpowers:karpathy-guidelines` (assumptions, simplicity, surgical scope, verification rigor)
3. Domain/implementation skills as needed
```

- [ ] **Step 2: Add required-background line to `skills/test-driven-development/SKILL.md`**

Insert after the `Core principle` paragraph:

```markdown
**REQUIRED BACKGROUND SKILL:** Use `superpowers:karpathy-guidelines` before implementation to keep changes minimal, explicit, and verifiable.
```

- [ ] **Step 3: Add required-background line to `skills/systematic-debugging/SKILL.md`**

Insert after the `Core principle` paragraph:

```markdown
**REQUIRED BACKGROUND SKILL:** Use `superpowers:karpathy-guidelines` to keep debugging hypotheses explicit and fixes surgical once root cause is confirmed.
```

- [ ] **Step 4: Add required-background line to `skills/writing-plans/SKILL.md`**

Insert after `Announce at start`:

```markdown
**REQUIRED BACKGROUND SKILL:** Use `superpowers:karpathy-guidelines` when drafting tasks so each task is simple, scoped, and verifiable.
```

- [ ] **Step 5: Add required workflow bullet to `skills/executing-plans/SKILL.md`**

In the `## Integration` section, add this bullet under `Required workflow skills`:

```markdown
- **superpowers:karpathy-guidelines** - REQUIRED: Keep execution assumptions explicit and code changes minimal/surgical
```

- [ ] **Step 6: Add required workflow bullet to `skills/subagent-driven-development/SKILL.md`**

In the `## Integration` section, add this bullet under `Required workflow skills`:

```markdown
- **superpowers:karpathy-guidelines** - REQUIRED: Keep task execution simple, scoped, and verifiable across subagents
```

- [ ] **Step 7: Verify all six files contain `karpathy-guidelines` references**

Run:

```bash
grep -n "karpathy-guidelines" skills/using-superpowers/SKILL.md skills/test-driven-development/SKILL.md skills/systematic-debugging/SKILL.md skills/writing-plans/SKILL.md skills/executing-plans/SKILL.md skills/subagent-driven-development/SKILL.md
```

Expected: one or more matches in each file.

- [ ] **Step 8: Commit**

```bash
git add skills/using-superpowers/SKILL.md skills/test-driven-development/SKILL.md skills/systematic-debugging/SKILL.md skills/writing-plans/SKILL.md skills/executing-plans/SKILL.md skills/subagent-driven-development/SKILL.md
git commit -m "feat(skills): integrate karpathy-guidelines across core development workflows"
```

---

### Task 10: Add Karpathy review guardrails to review assets

**Files:**
- Modify: `agents/code-reviewer.md`
- Modify: `skills/requesting-code-review/code-reviewer.md`

- [ ] **Step 1: Update `agents/code-reviewer.md` checklist**

Under `Code Quality Assessment`, add this bullet:

```markdown
- Validate Karpathy guardrails: assumptions explicit, implementation simple, edits surgical, and verification criteria concrete
```

- [ ] **Step 2: Update `skills/requesting-code-review/code-reviewer.md` checklist**

Insert this subsection under `## Review Checklist` before `Architecture`:

```markdown
**Karpathy Guardrails:**
- Assumptions made explicit?
- Simplest viable implementation used?
- Diff is surgical and request-scoped?
- Success criteria are objectively verifiable?
```

- [ ] **Step 3: Verify reviewer files include `Karpathy` checks**

Run:

```bash
grep -n "Karpathy" agents/code-reviewer.md skills/requesting-code-review/code-reviewer.md
```

Expected: matches in both files.

- [ ] **Step 4: Commit**

```bash
git add agents/code-reviewer.md skills/requesting-code-review/code-reviewer.md
git commit -m "feat(review): add karpathy-aligned review guardrails"
```

---

### Task 11: Add failing OpenCode plugin test for agent registration, then implement plugin support

**Files:**
- Modify: `tests/opencode/setup.sh`
- Modify: `tests/opencode/test-plugin-loading.sh`
- Modify: `.opencode/plugins/superpowers.js`

- [ ] **Step 1: Extend `tests/opencode/setup.sh` to include agents fixture**

Add these lines after skills installation block:

```bash
# Install agents
cp -r "$REPO_ROOT/agents" "$SUPERPOWERS_DIR/"
SUPERPOWERS_AGENTS_DIR="$SUPERPOWERS_DIR/agents"
```

And export at end:

```bash
export SUPERPOWERS_AGENTS_DIR
```

- [ ] **Step 2: Add new agent-registration assertion to `tests/opencode/test-plugin-loading.sh` (RED)**

Append this test block before final success output:

```bash
# Test 7: Verify config hook registers superpowers agents
echo "Test 7: Checking agent registration via config hook..."
if node --input-type=module <<'EOF'
import { pathToFileURL } from 'url';

const pluginPath = process.env.SUPERPOWERS_PLUGIN_FILE;
const module = await import(pathToFileURL(pluginPath).href);
const plugin = await module.SuperpowersPlugin({ client: {}, directory: process.cwd() });
const cfg = {};
await plugin.config(cfg);

const required = ["superpowers:code-reviewer", "superpowers:obsidian-wiki-maintainer"];
for (const name of required) {
  if (!cfg.agent || !cfg.agent[name]) {
    throw new Error(`Missing registered agent: ${name}`);
  }
}
EOF
then
    echo "  [PASS] Config hook registered expected superpowers agents"
else
    echo "  [FAIL] Config hook did not register expected superpowers agents"
    exit 1
fi
```

- [ ] **Step 3: Run plugin loading test and confirm it fails (RED)**

Run: `bash tests/opencode/test-plugin-loading.sh`

Expected: FAIL at the new Test 7 because plugin agent registration is not implemented yet.

- [ ] **Step 4: Implement agent registration in `.opencode/plugins/superpowers.js` (GREEN)**

Add helper functions near existing utility helpers:

```javascript
const getSuperpowersAgents = () => {
  const agentsDir = path.resolve(__dirname, '../../agents');
  if (!fs.existsSync(agentsDir)) return {};

  const out = {};
  for (const entry of fs.readdirSync(agentsDir, { withFileTypes: true })) {
    if (!entry.isFile() || !entry.name.endsWith('.md')) continue;

    const filePath = path.join(agentsDir, entry.name);
    const raw = fs.readFileSync(filePath, 'utf8');
    const { frontmatter, content } = extractAndStripFrontmatter(raw);

    const base = path.basename(entry.name, '.md');
    const agentName = frontmatter.name || base;
    const namespaced = agentName.includes(':') ? agentName : `superpowers:${agentName}`;
    const prompt = content.trim();
    if (!prompt) continue;

    const description =
      frontmatter.description && frontmatter.description !== '|' && frontmatter.description !== '>'
        ? frontmatter.description
        : `Superpowers agent: ${agentName}`;

    const config = {
      description,
      mode: frontmatter.mode || 'subagent',
      prompt
    };

    if (frontmatter.model && frontmatter.model !== 'inherit') {
      config.model = frontmatter.model;
    }

    out[namespaced] = config;
  }

  return out;
};
```

Then update the `config` hook to merge agent definitions without overriding user-defined entries:

```javascript
config.agent = config.agent || {};
const superpowersAgents = getSuperpowersAgents();
for (const [name, agentConfig] of Object.entries(superpowersAgents)) {
  if (!config.agent[name]) {
    config.agent[name] = agentConfig;
  }
}
```

- [ ] **Step 5: Re-run plugin loading test and confirm it passes (GREEN)**

Run: `bash tests/opencode/test-plugin-loading.sh`

Expected: all checks pass, including agent registration.

- [ ] **Step 6: Commit**

```bash
git add tests/opencode/setup.sh tests/opencode/test-plugin-loading.sh .opencode/plugins/superpowers.js
git commit -m "feat(opencode): auto-register agents from superpowers/agents with test coverage"
```

---

### Task 12: Update OpenCode docs for local-fork migration and extension visibility

**Files:**
- Modify: `.opencode/INSTALL.md`
- Modify: `docs/README.opencode.md`
- Modify: `README.md`

- [ ] **Step 1: Add local-fork install section to `.opencode/INSTALL.md`**

Insert this section after the main installation section:

````markdown
## Use this local fork directly (development)

To run OpenCode against this local repository instead of remote plugin fetch:

```bash
export OPENCODE_CONFIG_DIR=/Users/apb/workspaces/github.com/alexander-bergeron/superpowers/.opencode
```

Then remove any remote `superpowers@git+...` plugin entry from `opencode.json` to avoid loading two versions.

Verification:

```bash
opencode run --print-logs "list available skills" 2>&1 | grep -i superpowers
```

Expected: logs show plugin loading from local `.opencode/plugins/superpowers.js`.
````

- [ ] **Step 2: Add matching local-fork section to `docs/README.opencode.md`**

Insert the same local-fork workflow and verification command, and mention that local mode exposes both custom skills and custom agents from this fork.

- [ ] **Step 3: Update `README.md` skill listing for new extensions**

Under `## What's Inside` add these bullets:

```markdown
**Communication / Thinking Modes**
- **caveman** - High-density terse communication mode
- **grill-me** - One-question-at-a-time plan stress testing

**Cross-Cutting Philosophy**
- **karpathy-guidelines** - Simplicity, surgical diffs, explicit assumptions, verifiable outcomes

**Fork-Specific Obsidian Extensions**
- **obsidian-markdown** - Obsidian flavored markdown conventions
- **obsidian-canvas** - JSON Canvas conventions
- **obsidian-wiki-maintenance** - Vault hygiene and link/metadata maintenance workflow
```

Also add one short sentence in `## Philosophy`:

```markdown
- **Explicit assumptions + surgical changes** - Integrated via `karpathy-guidelines` across coding workflows
```

- [ ] **Step 4: Verify docs mention local mode and new skills**

Run:

```bash
grep -n "local fork\|karpathy-guidelines\|obsidian-wiki-maintenance\|caveman\|grill-me" .opencode/INSTALL.md docs/README.opencode.md README.md
```

Expected: matches in all three files.

- [ ] **Step 5: Commit**

```bash
git add .opencode/INSTALL.md docs/README.opencode.md README.md
git commit -m "docs: add local-fork opencode migration and new skill inventory"
```

---

### Task 13: Final verification sweep

**Files:**
- Verify changes only

- [ ] **Step 1: Verify new skills and agent files are present**

Run:

```bash
test -f skills/caveman/SKILL.md && \
test -f skills/grill-me/SKILL.md && \
test -f skills/karpathy-guidelines/SKILL.md && \
test -f skills/obsidian-markdown/SKILL.md && \
test -f skills/obsidian-canvas/SKILL.md && \
test -f skills/obsidian-wiki-maintenance/SKILL.md && \
test -f agents/obsidian-wiki-maintainer.md && \
echo "PASS: all new files exist"
```

Expected: `PASS: all new files exist`

- [ ] **Step 2: Verify plugin JavaScript syntax**

Run: `node --check .opencode/plugins/superpowers.js`

Expected: no output and exit code 0.

- [ ] **Step 3: Run OpenCode plugin tests**

Run: `bash tests/opencode/run-tests.sh --test test-plugin-loading.sh`

Expected: `STATUS: PASSED`.

- [ ] **Step 4: Check git status for expected files only**

Run: `git status --short`

Expected: only files listed in this plan are modified/added.

---

## Execution Notes

- Keep Obsidian skills clearly scoped and avoid changing non-Obsidian core behavior.
- Do not weaken existing superpowers anti-rationalization language while integrating Karpathy references.
- Do not overwrite user-defined OpenCode agent config entries during plugin agent injection.
- Run Task 11 in strict RED → GREEN order (failing assertion first, then plugin implementation).

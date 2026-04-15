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

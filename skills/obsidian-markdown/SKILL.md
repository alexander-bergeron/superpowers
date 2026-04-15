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

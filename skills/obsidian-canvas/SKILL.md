---
name: obsidian-canvas
description: Use when authoring or editing Obsidian `.canvas` / JSON Canvas files.
---

# Obsidian Canvas

Create valid JSON Canvas documents for Obsidian `.canvas` files.

## Use When

- Authoring or editing Obsidian `.canvas` / JSON Canvas files.

## Top-Level Shape

Top-level arrays are optional:

- `nodes` (optional)
- `edges` (optional)

```json
{
  "nodes": [],
  "edges": []
}
```

Use both arrays when authoring canvases in practice.

## Node Types

- `text`
- `file`
- `link`
- `group`

Every node must include: `id`, `type`, `x`, `y`, `width`, `height`.

Node-type fields:

- `text` node: required `text`
- `file` node: required `file` (optional `subpath`, which always starts with `#` if present)
- `link` node: required `url`
- `group` node: optional `label`, `background`, `backgroundStyle` (`cover` | `ratio` | `repeat`)

Generic optional node field:

- `color`

Node array order is ascending z-index: the first node is displayed below later nodes, and the last node is displayed on top.

## Edge Fields

Every edge must include: `id`, `fromNode`, `toNode`.

Optional edge fields:

- `fromSide`, `toSide`: `top` | `right` | `bottom` | `left`
- `fromEnd`, `toEnd`: `none` | `arrow` (`fromEnd` defaults to `none`; `toEnd` defaults to `arrow`)
- `label`, `color`

## Color Values

Node and edge `color` values use a canvas color value:

- hex format like `#FF0000`
- preset strings `"1"` through `"6"`

## Validation Rules

1. Node IDs must be unique among nodes. Edge IDs must be unique among edges.
2. Edge node references must point to existing node IDs.
3. Keep `x`, `y`, `width`, and `height` as integer pixels.
4. Keep JSON strictly valid (no comments, no trailing commas).

## Boundaries

- Not for Mermaid or PlantUML.
- Not for generic JSON tasks unrelated to Canvas.

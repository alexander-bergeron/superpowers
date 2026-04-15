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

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

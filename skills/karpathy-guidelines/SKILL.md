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

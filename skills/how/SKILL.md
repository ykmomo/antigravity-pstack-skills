---
name: how
description: >-
  Explain how a subsystem works, walk through code before changing something, or
  answer placement/ownership/layering questions ("where should this live",
  "which package owns this", "is this the right layer"). Use when the user
  invokes /how or asks for an architectural walkthrough of existing code.
---

# How

Explore the codebase to answer "how does X work?" questions.

If the scope is ambiguous, state your interpretation and explore. The user can redirect.

## 1. Explain

Invoke one read-only `research` subagent (`invoke_subagent` with `TypeName: "research"`) that explores and explains in one pass. Give it the user's question and this brief:

> You are writing an architectural explanation for a senior engineer. Explore the codebase and write an explanation that a senior engineer unfamiliar with this area could read and walk away with a solid mental model. They should understand the architecture well enough to start working in it confidently. You have read-only access to the codebase.

## 2. Present

Present the subagent's output. Light edits for clarity or context from the conversation are fine. Do not substantially rewrite it.

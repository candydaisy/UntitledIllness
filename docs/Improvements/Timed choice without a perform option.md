---
type: improvement
area: Story
priority: Low
effort: Small
status: Todo
system: "[[Elysia route]]"
tags: [project, improvement]
---

# Timed choice without a perform option

System: [[Elysia route]]

## Problem
Elysia's node `last_4` is `timed: true` but has no `type: "perform"` choice. When the timer runs out, `ElysiaMode.timeout_choice` falls back to the first unlocked choice, which may not be the answer the writer meant to be "what she says when she freezes".

## Suggested fix
Give `last_4` a `perform` choice, or remove `timed`. Add an `ElysiaMode.validate()` warning for timed nodes without a perform choice.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

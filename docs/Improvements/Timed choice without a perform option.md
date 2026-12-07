---
type: improvement
area: Story
priority: Low
effort: Small
status: Done
system: "[[Elysia route]]"
tags: [project, improvement]
---

# Timed choice without a perform option

System: [[Elysia route]]

## Problem
Elysia's node `last_4` is `timed: true` but has no `type: "perform"` choice. When the timer runs out, `ElysiaMode.timeout_choice` falls back to the first unlocked choice, which may not be the answer the writer meant to be "what she says when she freezes".

## Suggested fix
Give `last_4` a `perform` choice, or remove `timed`. Add an `ElysiaMode.validate()` warning for timed nodes without a perform choice.

## Fixed
`ElysiaMode.timeout_choice` falls back to the `neutral` choice before the first one, so `last_4` picks "Show it just to Kay, quietly". `ElysiaMode.validate()` warns about timed nodes with neither a perform nor a neutral choice.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

---
type: improvement
area: Code health
priority: Low
effort: Small
status: Done
system: "[[Flow Graph]]"
tags: [project, improvement]
---

# Notice flags in real_text are not checked

System: [[Flow Graph]]

## Problem
`StoryPlayer._validate()` and `FlowGraph.flag_names()` only scan `text` for `{detail|Flag}` links. A detail written inside Elysia's `real_text` would set a flag the checker and the debug page don't know about. No story does this today.

## Suggested fix
Scan `real_text` (and `cut`) as well in both places.

## Fixed
`StoryPlayer._validate()` and `FlowGraph.flag_names()` scan `text` and `real_text`. (`cut` is a true/false switch, not text, so there's nothing to scan.)

---
Back to [[Home]] · [[System Map.canvas|System Map]]

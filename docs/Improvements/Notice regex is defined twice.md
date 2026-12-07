---
type: improvement
area: Code health
priority: Low
effort: Small
status: Done
system: "[[Story Player]]"
tags: [project, improvement]
---

# Notice regex is defined twice

System: [[Story Player]]

## Problem
The `{shown text|FlagName}` pattern is defined as `StoryPlayer.NOTICE` and again as `Accessibility.NOTICE`. If one changes, noticing and screen-reader announcements drift apart.

## Suggested fix
Delete `StoryPlayer.NOTICE` and use `Accessibility.NOTICE` (as `FlowGraph` already does).

## Fixed
`StoryPlayer.NOTICE` is gone; the player uses `Accessibility.NOTICE`.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

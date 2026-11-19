---
type: improvement
area: Content
priority: Medium
effort: Large
status: Todo
system: "[[Voice lines]]"
tags: [project, improvement]
---

# Ulyn has no voice lines

System: [[Voice lines]]

## Problem
`Assets/audio/voice/` has Kay (1131 files) and Elysia (796) but no `Ulyn/` folder. His route plays silent while the other two are voiced.

## Suggested fix
Generate Ulyn's lines with the TTFUI voice tool (English and `_th`). No code change is needed; [[Story Audio]] finds the files by node id.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

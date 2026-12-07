---
type: improvement
area: Bug
priority: Low
effort: Small
status: Done
system: "[[Save Game]]"
tags: [project, improvement]
---

# Old save without scene key crashes load

System: [[Save Game]]

## Problem
`SaveGame.load_slot()` reads `data["scene"]` directly. A save file without that key (hand-edited, or from an early build) errors out instead of showing a message.

## Suggested fix
Use `data.get("scene", "")` and treat a missing scene like a broken slot: push an error and stay on the menu.

## Fixed
`SaveGame.load_slot()` uses `data.get("scene", "")` and refuses a missing or unknown scene with an error.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

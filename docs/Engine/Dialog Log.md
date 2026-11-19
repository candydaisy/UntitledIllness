---
type: system
side: engine
module: DialogLog
lines: 96
source_path: "Scripts/StoryEngine/dialog_log.gd"
tags: [project, system, engine]
---

# Dialog Log

`Scripts/StoryEngine/dialog_log.gd` · **96 lines**

A full-screen scrollable list of every line shown and every choice picked (choices in gold `> text`). Built in code, so the dialog scene needs no extra nodes.

- Opened with the Log button or **L**; closed with L, Esc or the 140×56 **Back** button (for touch screens).
- Self-edited lines are logged as the struck-out unsaid line plus what was said; cut-off thoughts show the unstruck partial line.
- Rewind removes the last 2 entries. The log is saved with the game ([[Save Game]]).
- Choice timers pause while the log is open.

Related: [[Story Player]], [[Accessibility]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

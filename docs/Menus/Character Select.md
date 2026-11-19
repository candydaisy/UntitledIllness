---
type: system
side: ui
module: selections
lines: 79
source_path: "Scenes/Menus/selections.gd"
tags: [project, system, ui]
---

# Character Select

`Scenes/Menus/selections.gd` · **79 lines**

Four character buttons (shown as initials) and a Start button.

| Button | Scene |
|---|---|
| K | `Scenes/Characters/Kay.tscn` → [[Kay route]] |
| E | `Scenes/Characters/Elysia.tscn` → [[Elysia route]] |
| U | `Scenes/Characters/Ulyn.tscn` → [[Ulyn route]] |
| R | not playable yet (Start stays disabled) |

Start fades to black over 1.5 s, waits 1 s, then changes scene. Each button's screen-reader description is read from the labels on its character card.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

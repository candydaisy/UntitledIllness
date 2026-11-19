---
type: system
side: engine
module: SaveGame
lines: 56
source_path: "Scripts/StoryEngine/save_game.gd"
tags: [project, system, engine]
---

# Save Game

`Scripts/StoryEngine/save_game.gd` · **56 lines**

Save slots in `user://saves/`: `slot_N.json` plus a 480×270 `slot_N.png` thumbnail.

A save holds: `scene`, `character`, `node`, `meters`, `flags`, `stage` snapshot, current `amb`, the full `log`, and `saved_at`.

Loading works across scenes: `load_slot()` puts the data in the static `pending`, switches to the saved scene, and [[Story Player]] picks it up in `_ready()`. If the node no longer exists (story edited), it warns and starts over at `start_node`. Saves from before modes existed only have `weight` and are read as Kay's meter.

The thumbnail is taken when the in-game [[Setting Menu]] opens, before it covers the screen.

Related: [[Setting Menu]], [[Old save without scene key crashes load]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

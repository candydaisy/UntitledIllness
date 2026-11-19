---
type: system
side: ui
module: RelationshipWeb
lines: 323
source_path: "Scenes/Menus/relationship_web.gd"
tags: [project, system, ui]
---

# Relationship Web

`Scenes/Menus/relationship_web.gd` · **323 lines**

The Gallery: an Obsidian-style force graph of the cast, read entirely from `Story/relationships.json` (19 characters, 28 links). Playable characters (Kay, Elysia, Ulyn) are colored 16 px dots; everyone else is a grey 10 px dot.

- Click a dot: its links light up, connected characters show what they are to it, and a side panel shows picture and details.
- Drag dots, drag empty space to pan, scroll to zoom (0.4–2.5×). Arrow keys move between characters for keyboard and screen-reader players.
- Physics: repulsion 30000, spring 0.02, gravity 0.004, damping 0.85, cooling 0.995 per frame.
- In debug builds it warns about story speakers missing from the JSON.

Related: [[Title Menu]], [[Cast.base]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

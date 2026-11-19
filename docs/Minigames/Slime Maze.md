---
type: minigame
route: "[[Elysia route]]"
meter: mask
scene: "Scenes/Minigames/slime_maze.tscn"
source_path: "Scenes/Minigames/slime_maze.gd"
lines: 277
results: "absorbed, checked"
settings: "flakes 3"
used_at: "garden_maze"
tags: [project, minigame]
---

# Slime Maze

`Scenes/Minigames/slime_maze.gd` · **277 lines** · [[Elysia route]] · reads `mask`

A 15×9 maze on bark. Drop oat flakes; the slime spreads through every corridor at once (6 cells/s), then pulls back over 1.5 s to the paths that reach the flakes, and holds 1.5 s.

Now and then "Is someone on the path?" pops up for 2 s: every 7 s at mask 0 down to every 2 s at mask 100 (±20 %).

| Result | When |
|---|---|
| `absorbed` | never pressed the check button |
| `checked` | pressed it (or C) at least once |

Keyboard: arrows move a cursor, Enter drops a flake, each cell is announced to screen readers.

> [!note]
> The kept network is the union of breadth-first paths **from the start** to each flake, not the shortest network linking the flakes to each other.

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

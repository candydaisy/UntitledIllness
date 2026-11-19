---
type: minigame
route: "[[Elysia route]]"
meter: mask
scene: "Scenes/Minigames/the_version.tscn"
source_path: "Scenes/Minigames/the_version.gd"
lines: 115
results: "perfect, real"
settings: "seconds 12"
used_at: "tue_cheer_2"
tags: [project, minigame]
---

# The Version

`Scenes/Minigames/the_version.gd` · **115 lines** · [[Elysia route]] · reads `mask`

Fixing her face in the front camera before "good morning". Drag **Smile** and **Eyes** (both start at 0.3, a tired face) to match a faint "perfect" outline at (0.8, 0.7), then "Take it".

| Constant | Value |
|---|---|
| Match tolerance | ±0.08 on both sliders |
| Outline drift | 0.003 × mask (±0.3 at mask 100) |

| Result | When |
|---|---|
| `perfect` | matched at the moment it's taken (or when time runs out) |
| `real` | taken unmatched, Escape, or time ran out unmatched |

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

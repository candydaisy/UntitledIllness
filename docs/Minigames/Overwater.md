---
type: minigame
route: "[[Kay route]]"
meter: weight
scene: "Scenes/Minigames/overwater.tscn"
source_path: "Scenes/Minigames/overwater.gd"
lines: 122
results: "left_it, right, drowned"
settings: "line 0.6, seconds 10"
used_at: "weeks_2"
tags: [project, minigame]
---

# Overwater

`Scenes/Minigames/overwater.gd` · **122 lines** · [[Kay route]] · reads `weight`

Watering the garden. Hold to pour, let go at the line. The soil starts damp (0.35); Ms. Noi told him to leave it.

| Constant | Value |
|---|---|
| Pour speed | 0.25/s, wobbling by ±0.012 × weight |
| Drip after letting go | 0.0012 × weight |
| Tolerance around the line | ±0.06 |
| Hand shake | 0.15 px per weight point |

| Result | When (as coded) |
|---|---|
| `left_it` | never poured |
| `drowned` | soil went past line + 0.06 |
| `right` | poured, and not past line + 0.06 (see the bug note) |

Related: [[Overwater counts stopping far below the line as right]]

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

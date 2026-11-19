---
type: minigame
route: "[[Ulyn route]]"
meter: unsaid
scene: "Scenes/Minigames/type_delete.tscn"
source_path: "Scenes/Minigames/type_delete.gd"
lines: 100
results: "sent, deleted"
settings: "seconds 15, message hi mom. sorry. i'm eating."
used_at: "seven_decline_1"
tags: [project, minigame]
---

# Type and Delete

`Scenes/Minigames/type_delete.gd` · **100 lines** · [[Ulyn route]] · reads `unsaid`

Texting Mom on Tan's balcony. Any key (or a tap on the message) types the next letter; letters delete themselves from the end.

| Constant | Value |
|---|---|
| Delete interval | 0.6 s − 0.005 × unsaid, min 0.15 s |

| Result | When |
|---|---|
| `sent` | Send or Enter while text is showing |
| `deleted` | the box emptied again, Escape, or time ran out |

The message goes through `tr()`, so its Thai version lives in `ui.csv`.

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

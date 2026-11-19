---
type: minigame
route: "[[Kay route]]"
meter: weight
scene: "Scenes/Minigames/get_up.tscn"
source_path: "Scenes/Minigames/get_up.gd"
lines: 134
results: "won, tried, gave_up"
settings: "seconds 12, max_progress 1, give_up_after 3, clock 6:30"
used_at: "absent_1, endA_1"
tags: [project, minigame]
---

# Get Up

`Scenes/Minigames/get_up.gd` · **134 lines** · [[Kay route]] · reads `weight`

Getting out of bed. Hold Space, the mouse or the screen to sit up; let go and he sinks back.

| Constant | Value |
|---|---|
| Rise while holding | 0.45/s − 0.003 × weight (min 0.05), × e^(−2 × progress) so the top crawls |
| Sink when not holding | 0.2/s + 0.004 × weight |
| Push per press | 0.03 |
| Bar shake at the cap | 6 px |
| Screen shake at full bar | 9 px |

| Result | When |
|---|---|
| `won` | bar reaches 1.0 |
| `tried` | alarm ran out after at least one press |
| `gave_up` | no press for `give_up_after` s after trying, Escape, "Stay in bed", or never pressed |

`max_progress` below 1 makes winning impossible: at `absent_1` it's 0.8.

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

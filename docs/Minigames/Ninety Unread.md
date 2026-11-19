---
type: minigame
route: "[[Ulyn route]]"
meter: busy
scene: "Scenes/Minigames/ninety_unread.tscn"
source_path: "Scenes/Minigames/ninety_unread.gd"
lines: 157
results: "declined, let_ring"
settings: "before_call 8, after_call 8, ring_time 6, unread 90"
used_at: "busy_4"
tags: [project, minigame]
---

# Ninety Unread

`Scenes/Minigames/ninety_unread.gd` · **157 lines** · [[Ulyn route]] · reads `busy`

Sports day group chat. Message cards pop up on the desk; tap one to answer it. At 7:00 PM Mom calls, and the only button is **Decline**.

| Constant | Value |
|---|---|
| New message every | 1.6 s at busy 0 down to 0.5 s at busy 100 (±30 %) |
| Cards on the desk | max 14; more only raise the count |
| Message pool | 16 lines |
| Clock | 6:52 PM → 7:00 at the call |

| Result | When |
|---|---|
| `declined` | pressed Decline (or D) |
| `let_ring` | let it ring out |

The game ends `after_call` seconds after the call starts, either way. The ring sound node `%Ring` is optional and not required.

> [!note]
> The 3 cards spawned at start also add to the count, so the counter starts at 93, not the `unread` setting of 90.

All minigames follow one contract: `start(settings, meters, time_mult)` is called before the scene is added, and it emits `finished(result)`. See [[Story Player]].

---
Back to [[Home]] · [[System Map.canvas|System Map]]

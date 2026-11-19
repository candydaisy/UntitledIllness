---
type: system
side: engine
module: EmotionalWeight
lines: 36
source_path: "Scripts/StoryEngine/emotional_weight.gd"
tags: [project, system, engine]
---

# Emotional Weight

`Scripts/StoryEngine/emotional_weight.gd` · **36 lines**

Kay's single meter. A value clamped to `0–max` (100) and a state that emits `state_changed` when it crosses a threshold.

| State | Range (% of max) |
|---|---|
| LOW | under 30 |
| MEDIUM | 30 to under 50 |
| HIGH | 50 to under 80 |
| CRITICAL | 80+ |

[[Kay route]] turns the state into tint, typing speed and typing volume.

> [!note]
> The project README describes Emotional Weight as the game's central system. In code only Kay uses it; Elysia and Ulyn have their own meters (see [[Story Modes]]).

Related: [[Story Modes]], [[Kay route]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

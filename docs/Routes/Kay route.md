---
type: route
character: Kay
module: kay_mode
lines: 79
source_path: "Scripts/StoryEngine/modes/kay_mode.gd"
story_path: "Story/Kay/flow_graph.json"
meters: "weight"
nodes: 1228
choice_nodes: 44
secrets: 66
th_entries: 1228
voice_files: 1131
tags: [project, route]
---

# Kay route

Story: `Story/Kay/flow_graph.json` (1228 nodes) · prose: `Story/Kay/Kay_Story.md` · mode: `Scripts/StoryEngine/modes/kay_mode.gd` (**79 lines**)

Kay is the one everyone goes to for advice; inside, he overthinks and hides it. His route uses one visible-in-effect meter, [[Emotional Weight]].

## Mode rules (`KayMode`)

| Setting | Value |
|---|---|
| Starting weight | 55 (MEDIUM) |
| Choice key | `weight_change` (+ = more pressure) |
| Choice types | neutral, honest, helpful |
| Locks | `helpful` choices lock at CRITICAL (80+) |

| State | World tint | Typing speed | Typing sound |
|---|---|---|---|
| LOW | 1.0 (none) | ×1.0 | −21 dB |
| MEDIUM | 0.75 grey | ×0.9 | −19 dB |
| HIGH | 0.52 grey | ×0.7 | −17 dB |
| CRITICAL | 0.32 grey | ×0.5 | −14 dB |

The tint tweens over 0.8 s and covers everything outside the dialog layer, minigames included.

## Story shape

- 44 choice nodes, 66 secrets. Meter secrets: `phone_3` weight > 60, `bug_gate_1` > 60, `mnight_1` > 70.
- Minigames: [[Overwater]] at `weeks_2`, [[Get Up]] at `absent_1` (`max_progress` 0.8, so it can't be won) and again at `endA_1` (20 s).

## Endings (`last_1` → `last_2`)

| Ending | Condition | Last node |
|---|---|---|
| A | weight < 35 | `endA_garden_13` |
| B | weight < 65 | `endB_24` |
| C | otherwise | `endC_msg_7` |

Related: [[Story Modes]], [[Routes.base]], [[Main Flow.canvas|Main Flow]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

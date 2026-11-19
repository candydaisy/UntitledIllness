---
type: route
character: Ulyn
module: ulyn_mode
lines: 122
source_path: "Scripts/StoryEngine/modes/ulyn_mode.gd"
story_path: "Story/Ulyn/flow_graph.json"
meters: "busy, unsaid"
nodes: 569
choice_nodes: 21
secrets: 11
th_entries: 569
voice_files: 0
tags: [project, route]
---

# Ulyn route

Story: `Story/Ulyn/flow_graph.json` (569 nodes) · prose: `Story/Ulyn/Ulyn_Story.md` · mode: `Scripts/StoryEngine/modes/ulyn_mode.gd` (**122 lines**)

Ulyn is loud, funny and on every committee, so he never has to be at home. His route is about avoidance. Both meters are hidden; **unsaid decides the ending**.

## Mode rules (`UlynMode`)

| Setting | Value |
|---|---|
| Starting busy / unsaid | 60 / 50 |
| Choice keys | `busy_change`, `unsaid_change` |
| Choice types | neutral, honest, helpful, open |
| Locks | `open` (honest about himself) locks when busy > 80. `honest` about others and `helpful` never lock |
| Cut-off thoughts | at busy ≥ 60, a node with `cut` is typed up to `cut_after`, breaks off with "—", and becomes `cut` |
| Quiet lines | `quiet: true` types at ×0.6 and can't be skipped or auto-advanced |
| Rushing | every other line types `1 + (busy − 50) × 0.01` faster when busy > 50 |
| Calls | ring 6 s; ringing out picks the `neutral` choice (decline) |

## Story shape

- 21 choice nodes, 4 calls, 4 `cut` lines, 13 quiet lines, 3 details to notice, 11 secrets.
- Minigames: [[Ninety Unread]] at `busy_4`, [[Type and Delete]] at `seven_decline_1`.

## Endings (`ending_1` → `ending_2`)

| Ending | Condition | Last node |
|---|---|---|
| A | unsaid < 35 | `endA_night_3` |
| B | unsaid < 65 | `endB_garden_12` |
| C | otherwise | `endC_msg_9` |

Related: [[Story Modes]], [[Phone Popup]], [[Ulyn has no voice lines]], [[Routes.base]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

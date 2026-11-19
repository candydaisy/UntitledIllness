---
type: route
character: Elysia
module: elysia_mode
lines: 92
source_path: "Scripts/StoryEngine/modes/elysia_mode.gd"
story_path: "Story/Elysia/flow_graph.json"
meters: "mask, energy"
nodes: 868
choice_nodes: 32
secrets: 20
th_entries: 868
voice_files: 796
tags: [project, route]
---

# Elysia route

Story: `Story/Elysia/flow_graph.json` (868 nodes) · prose: `Story/Elysia/Elysia_Story.md` · mode: `Scripts/StoryEngine/modes/elysia_mode.gd` (**92 lines**)

Elysia is friendly and liked, and works hard at never being "weird" again. Her route is about performing a version of herself. Both meters are hidden.

## Mode rules (`ElysiaMode`)

| Setting | Value |
|---|---|
| Starting mask / energy | 60 / 60 |
| Choice keys | `mask_change`, `energy_change` |
| Choice types | neutral, honest, helpful, perform |
| Self-edit | at mask ≥ 60, a node's `real_text` is typed, deleted, and replaced by `text`; below 60 she says the real line |
| Timed choices | nodes with `timed: true` give 8 s at mask 0 down to 4 s at mask 100; running out picks the unlocked `perform` choice |
| Locks | `honest` locks when energy < 20 or mask > 85 |

## Story shape

- 32 choice nodes, 9 timed, 7 with `real_text`, 20 secrets.
- Minigames: [[The Version]] at `tue_cheer_2`, [[Slime Maze]] at `garden_maze`.

## Endings (`ending_1` → `ending_3`)

| Ending | Condition (checked in order) | Last node |
|---|---|---|
| C | mask > 69 | `endC_msg_7` |
| B | mask > 49 | `endB_14` |
| A | energy > 54 | `endA_end_6` |
| B | otherwise | `endB_14` |

Related: [[Story Modes]], [[Typewriter]], [[Timed choice without a perform option]], [[Routes.base]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

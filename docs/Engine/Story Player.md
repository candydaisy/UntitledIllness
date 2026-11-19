---
type: system
side: engine
module: StoryPlayer
lines: 790
source_path: "Scripts/StoryEngine/story_player.gd"
tags: [project, system, engine]
---

# Story Player

`Scripts/StoryEngine/story_player.gd` · **790 lines**

The heart of the game. One script, attached to the root of every character's story scene (`Kay.tscn`, `Elysia.tscn`, `Ulyn.tscn`). It loads the route's [[Flow Graph]], asks the route's [[Story Modes|mode]] how to play each line, and runs the dialog box, choices, calls, minigames, log, rewind, Auto and saving.

## Inspector settings

| Export | Default | What it does |
|---|---|---|
| `flow_graph_path` | `res://Story/Kay/flow_graph.json` | Which story to play |
| `end_scene_path` | `title_menu.tscn` | Where to go when a node has no `next` |
| `start_node` | `"1"` (all three scenes set `"start"`) | First node |
| `mode` | empty = `KayMode` | The route's rules, see [[Story Modes]] |
| `choice_delay` | 1.5 s | Wait after a line before choices / minigame show |
| `auto_delay` + `auto_delay_per_char` | 1.2 s + 0.03 s/char | How long Auto waits |
| `screen_reader_timer_mult` | 3.0 | Timed choices, calls and minigames last 3× longer with a screen reader |
| `speaker_dim` / `speaker_bounce` / `speaker_bounce_time` | 0.55 / 14 px / 0.28 s | Speaker highlight, see [[Story Stage]] |

## How one line plays (`process_node`)

1. Bumps `_node_serial` so any older `await` knows to bail out.
2. Works out the `secret` target now ([[Flow Graph]] `secret_target`), using meters and flags as they are *before* the player leaves this node.
3. Starts ambience, awaits the background / character fades ([[Story Stage]]).
4. Plays sfx and voice ([[Story Audio]]), sets the name plate, applies the emotion typing multiplier.
5. Asks the mode for the line (`line_for`) and types it with the [[Typewriter]], either plain or as a self-edit (`unsaid` then `text`).
6. Logs it ([[Dialog Log]]) and announces it ([[Accessibility]]).

When typing finishes, `_show_choices` shows up to **3** choice buttons, a ringing phone ([[Phone Popup]]) for `call` nodes, or a minigame for `minigame` nodes.

## Numbers

| Constant | Value |
|---|---|
| `BASE_TYPING_SPEED` | 30 chars/s |
| Emotion multipliers | angry 1.8, nervous 0.8, tired 0.6, sad 0.5 |
| Final speed | 30 × emotion × `mode.speed_multiplier()` × `mode.line_speed()` |
| Noticed detail alpha | 0.55 |
| Timer bar | 6 px tall, white 80 % |
| Minigame z-index | 10 |

## Input

- Advance: `dialog_process` (Enter, left click, Space, X, joypad A, wheel up...). Rewind: `dialog_deprocess` (Backspace, wheel down...).
- Rewind stops at the last choice: history entries pushed by a choice are marked `from_choice`.
- Shortcuts: **1–3** pick a choice, **N** notices a detail, **A** toggles Auto, **L** opens the log, **Esc** opens the [[Setting Menu]].
- While a minigame runs, the player ignores all input; the minigame handles its own.

## Noticing

`{shown text|FlagName}` in a line becomes a clickable link in `notice_color` (`#f2b33d` by default). Clicking (or N) sets the flag. A choice with `requires: FlagName` only appears if the flag is set.

## Minigames

`_start_minigame` waits `choice_delay`, instantiates the scene, calls `start(settings, meters, time_mult)`, hides the dialog, and awaits `finished(result)`. The matching `results[result]` entry is then treated exactly like a picked choice. See [[Minigames.base]].

## Language switch

On `NOTIFICATION_TRANSLATION_CHANGED` it re-applies the translation and redraws the current line, its log entry, choices and phone buttons without moving the story or restarting timers. See [[Translations]].

## Debug checks

In debug builds `_validate()` prints warnings for broken `next` links, bad translations, keys the mode doesn't know, unknown choice types, `requires` flags nothing sets, missing minigame scenes, call nodes without choices, unknown meters in secrets, and unknown backgrounds / characters / animations / sounds.

Related: [[Story Modes]], [[Flow Graph]], [[Save Game]], [[Timeout with no visible choices crashes]], [[Screen reader check reads settings file every line]], [[Notice regex is defined twice]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

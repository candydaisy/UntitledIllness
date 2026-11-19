---
type: system
side: engine
module: StoryMode
lines: 100
source_path: "Scripts/StoryEngine/modes/story_mode.gd"
tags: [project, system, engine]
---

# Story Modes

`Scripts/StoryEngine/modes/story_mode.gd` · **100 lines**

A `Resource` that decides how one character plays: meters, what choices do to them, which choices lock, timers, how a line is typed, and screen effects. [[Story Player]] does everything else, so a new character only needs a new mode.

The mode is set on the story scene's root in the Inspector and **duplicated on load**, so meters never leak into the scene file or the next playthrough.

| Hook | Base behavior | Overridden by |
|---|---|---|
| `get_meters` / `set_meters` | `{}` | all three |
| `apply_choice` | nothing | all three |
| `is_locked` | false | all three |
| `choice_time` | 0 (untimed) | Elysia (`timed`), Ulyn (`call`) |
| `timeout_choice` | first unlocked, else `choices[0]` | Elysia (perform), Ulyn (neutral) |
| `line_for` | `{text}` | Elysia (`real_text`), Ulyn (`cut`) |
| `can_skip` / `auto_allowed` / `line_speed` | true / true / 1.0 | Ulyn (`quiet`) |
| `speed_multiplier` / `apply_effects` | 1.0 / nothing | Kay (grey tint, slow text) |
| `validate` | none | Ulyn (`cut_after` checks) |

Base keys every story may use: `speaker, text, emotion, next, choices, secret, background, show_characters, hide_characters, expression, sfx, amb, voice, call, minigame, settings, results`. Base choice keys: `text, type, next, set_flag, requires`.

The three modes are documented with their routes: [[Kay route]] (`kay_mode.gd`, 79 lines), [[Elysia route]] (`elysia_mode.gd`, 92 lines), [[Ulyn route]] (`ulyn_mode.gd`, 122 lines).

Related: [[Emotional Weight]], [[Timeout with no visible choices crashes]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

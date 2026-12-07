---
type: system
side: tooling
module: Tests
lines: 10
source_path: "Tests/run_all.sh"
tags: [project, system, tooling]
---

# Tests

`Tests/run_all.sh` · **10 lines**

`Tests/run_all.sh` runs every `Tests/test_*.gd` headless (`godot --headless -s`, 120 s timeout each) and fails if any doesn't print `PASS`. Needs `godot` on `PATH`.

| Test | Covers |
|---|---|
| `test_font.gd` | Thai glyphs in the font |
| `test_language.gd` | switching locale, saved setting |
| `test_story_language.gd` | story text in Thai |
| `test_story_switch.gd` | mid-story switch redraws line / choices / phone; saves; translation checker |
| `test_translation_complete.gd` | every route fully translated and valid |
| `test_typewriter_thai.gd` | Thai combining marks type and delete together |
| `test_speaker_highlight.gd` | speaker dimming and bounce |
| `test_voice.gd` / `test_voice_tags.gd` | voice paths and stripping `[tags]` |
| `test_new_minigames.gd` | results of every minigame: Overwater, The Version, Type and Delete, Get Up, Slime Maze, Ninety Unread |
| `test_modes.gd` | mode locks and timeout picks, `real_text` flags, [[Save Game]] round-trip |
| `test_place_audio.gd` | every story sfx/amb exists; place ambience and music start |

Not covered by tests: ending thresholds (secrets).

Related: [[Minigames without tests]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

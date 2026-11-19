---
type: system
side: engine
module: Translations
lines: 193
source_path: "Scripts/StoryEngine/flow_graph.gd"
tags: [project, system, engine]
---

# Translations

`Scripts/StoryEngine/flow_graph.gd` · **193 lines**

English and Thai, switchable at any time from the [[Setting Menu]], even mid-scene.

| What | Where | Status |
|---|---|---|
| Story text | `Story/<Route>/th.json`, by node id | Kay 1228/1228, Elysia 868/868, Ulyn 569/569 entries |
| Menus, buttons, minigame text | `Translations/ui.csv` (`keys,en,th`; the English is the key) | 293 rows |
| Voice | `<node id>_th.mp3` next to the English | see [[Voice lines]] |

- Locales live in `SettingMenu.LOCALES = ["en", "th"]`; the choice is saved in `user://settings.cfg` under `[general] locale`.
- Missing Thai keys play in English, so a half-done translation still runs.
- Story text controls have auto-translate turned **off** so `ui.csv` never touches story lines.
- Thai typing is handled by the [[Typewriter]]; the font test is `Tests/test_font.gd`.
- `Tests/test_translation_complete.gd` checks all three routes.

Related: [[Flow Graph]], [[Story Player]], [[Tests]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

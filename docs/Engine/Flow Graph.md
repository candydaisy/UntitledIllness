---
type: system
side: engine
module: FlowGraph
lines: 193
source_path: "Scripts/StoryEngine/flow_graph.gd"
tags: [project, system, engine]
---

# Flow Graph

`Scripts/StoryEngine/flow_graph.gd` · **193 lines**

Loads a route's `flow_graph.json`, keeps the English untouched in `source`, and builds `nodes` = English with the current language's `<locale>.json` laid on top.

- **Translatable keys:** `text`, `real_text`, `cut`, `cut_after`, choice texts (by index, before filtering) and minigame result texts. Never `next`, flags or meters.
- **Voice tags:** ElevenLabs tags like `[sighs]` (a lowercase word or phrase in square brackets, plus trailing spaces) are stripped from `text` and `real_text` at load. They stay in the JSON for the voice generator.
- **Secrets:** `flag_true`, `flag_false`, and `<meter>_above` / `<meter>_below` for any meter the mode has. *Above* and *below* are strict (`>` / `<`).
- `find_broken_links()`: every `next` (node, choices, results, secret) that points nowhere.
- `check_translation()`: wrong choice count, unknown result names, changed `{detail|Flag}` links, `cut_after` that isn't the start of the Thai `text`.
- `translated_count()`: the `th: Kay 899/899` line printed in the editor.
- `flag_names()`: every flag set or checked, for the debug page in [[Setting Menu]].

Related: [[Story Player]], [[Translations]], [[Routes.base]], [[Notice flags in real_text are not checked]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

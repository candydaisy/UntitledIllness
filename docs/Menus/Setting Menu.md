---
type: system
side: ui
module: SettingMenu
lines: 387
source_path: "Scenes/Menus/setting.gd"
tags: [project, system, ui]
---

# Setting Menu

`Scenes/Menus/setting.gd` · **387 lines**

One scene used twice: on the title screen and inside every story (`Dialog/Setting`). Pages: Settings, Save, Load, and Debug (debug builds only).

- **Volume:** Master, Ambience, Sfx, Voice sliders (0–1 linear, 0 = mute), saved to `user://settings.cfg` `[volume]`.
- **Language:** English / ไทย, see [[Translations]].
- **Screen reader:** Auto / On / Off, see [[Accessibility]].
- **Save / Load:** slots via [[Save Game]], overwrite and load ask for confirmation. Save is disabled on the title screen.
- **Exit:** in a story, back to the title (asks first); on the title, quit (asks first).
- **Debug page:** jump to any minigame node or node id, drag every meter 0–100, toggle every flag from `FlowGraph.flag_names()`.

Related: [[Story Player]], [[Title Menu]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

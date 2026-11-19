---
type: system
side: engine
module: Accessibility
lines: 117
source_path: "Scripts/StoryEngine/accessibility.gd"
tags: [project, system, engine]
---

# Accessibility

`Scripts/StoryEngine/accessibility.gd` · **117 lines**

Screen reader support on top of Godot's built-in AccessKit.

- **When it's on:** the "Screen reader" setting is **On**, or **Auto** and a reader is detected (Godot's check, then on Linux the `org.a11y.Bus` `ScreenReaderEnabled` property via `gdbus`, checked once per launch), or the game was started with `-- --screen-reader`.
- **What changes:** each line is read in full (no typing animation), choices are read as a numbered list, focus moves to the first choice, timers last `screen_reader_timer_mult` (3×) longer, and things only visible on screen are described ("Typed, then deleted: ...", "... cut off. Then: ...", "Something to notice: ... Press N to notice it.").
- `speech()` strips `{detail|Flag}` markup, BBCode and `*asterisks*`.
- The setting is stored in `user://settings.cfg` under `[accessibility] screen_reader` (0 Auto, 1 On, 2 Off).

Related: [[Story Player]], [[Setting Menu]], [[Screen reader check reads settings file every line]], [[Notice regex is defined twice]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

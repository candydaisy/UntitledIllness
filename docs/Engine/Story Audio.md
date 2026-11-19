---
type: system
side: engine
module: StoryAudio
lines: 156
source_path: "Scripts/StoryEngine/story_audio.gd"
tags: [project, system, engine]
---

# Story Audio

`Scripts/StoryEngine/story_audio.gd` · **156 lines**

Sound effects, looping ambience and voice lines.

| Channel | Volume | Notes |
|---|---|---|
| SFX | −10 dB | 13 sounds: Alarm, Bednoises, Shower, Walkingstep, Softpat, Sigh, Waterspraying, Pageturning, Writing, Notification, Scrolls, Bodyfallonbed, Inhale |
| Ambience | −18 dB | **1 loop:** `Bedroom` (`amb/1.wav`). SchoolChatter, Class, Cafeteria, Road and school are commented out |
| Voice | 0 dB | Files, not a list |

- Crossfades and fade-outs take 0.6 s. `"stop"` fades a channel out.
- **Voice lines** are found by path: `Assets/audio/voice/<Route>/<node id>.mp3`, plus `_th.mp3` for Thai. A node's `voice` key can name a file directly. Lines without a file stay silent with no warning. The previous voice is cut off whenever the dialog moves on.
- Voice files on disk: **Kay 1131** mp3 (565 Thai), **Elysia 796** (398 Thai), **Ulyn 0**.

Related: [[Story Player]], [[Voice lines]], [[Ulyn has no voice lines]], [[Only one ambience loop]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

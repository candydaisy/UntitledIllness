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
| SFX | −10 dB | 27 sounds: Alarm, Bednoises, Shower, Walkingstep, Softpat, Sigh, Waterspraying, Pageturning, Writing, Notification, Scrolls, Bodyfallonbed, Inhale, plus Doorknock, Dooropen, Doorclose, Schoolbell, Phonering, Chairsqueak, Chairdrag, Bagdrop, Busarrive, Fridgeopen, Eggsizzle, Platedown, Cupdown, Windgust |
| Ambience (music) | −18 dB | `Bedroom` plus music loops `Music2`–`Music15` (`amb/N.wav`). Changing `background` picks the place's track (`PLACE_MUSIC`); a node's own `amb` wins |
| Place ambience | −8 dB | 14 loops in `amb/place/`, picked by `background` (`PLACE`). Bedrooms, bathrooms and BlackScreen stay quiet |
| Voice | 0 dB | Files, not a list |

- Crossfades and fade-outs take 0.6 s. `"stop"` fades a channel out.
- **Voice lines** are found by path: `Assets/audio/voice/<Route>/<node id>.mp3`, plus `_th.mp3` for Thai. A node's `voice` key can name a file directly. Lines without a file stay silent with no warning. The previous voice is cut off whenever the dialog moves on.
- Voice files on disk: **Kay 1131** mp3 (565 Thai), **Elysia 796** (398 Thai), **Ulyn 0**.

Related: [[Story Player]], [[Voice lines]], [[Ulyn has no voice lines]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

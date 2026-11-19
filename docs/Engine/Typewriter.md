---
type: system
side: engine
module: Typewriter
lines: 155
source_path: "Scripts/StoryEngine/typewriter.gd"
tags: [project, system, engine]
---

# Typewriter

`Scripts/StoryEngine/typewriter.gd` · **155 lines**

Reveals a `RichTextLabel` one character at a time with a typing sound, and supports **self-editing**: type a line, hold, delete it, type another (Elysia), or type, hold, and cut straight to another (Ulyn).

| Constant | Value |
|---|---|
| Pause after `,` | 0.15 s |
| Pause after `. ! ?` | 0.35 s |
| Hold before deleting | 0.6 s |
| Delete speed | 2.5 × typing speed |
| Typing sound pitch | random 1.30–1.50 |
| Silent characters | space , . ! ? |

- Thai combining vowels and tone marks (U+0E31, U+0E34–0E3A, U+0E47–0E4E) appear and delete together with their base letter, so a Thai letter is never shown half-drawn.
- `skip()` jumps straight to the final text (the edited version if there is one).
- `stop()` leaves without emitting `finished`.

Related: [[Story Player]], [[Elysia route]], [[Ulyn route]], [[Translations]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

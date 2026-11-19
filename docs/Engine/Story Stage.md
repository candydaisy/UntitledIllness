---
type: system
side: engine
module: StoryStage
lines: 168
source_path: "Scripts/StoryEngine/story_stage.gd"
tags: [project, system, engine]
---

# Story Stage

`Scripts/StoryEngine/story_stage.gd` · **168 lines**

Backgrounds, character sprites and expressions. Everything is found **by node name**: `"background": "Gate"` shows the child of `Bgs` named `Gate`.

- Fades take **0.67 s**; all fades on a node run together and [[Story Player]] awaits them.
- `snapshot()` / `restore()` record what's on screen, for rewind and [[Save Game]].
- **Speaker highlight:** everyone on stage who isn't talking is dimmed to 0.55 brightness (fade 0.335 s), and a new speaker hops 14 px over 0.28 s. Narration or an off-stage speaker leaves everyone at full brightness.
- **Speaker names:** `"Ms. Noi"` → `MsNoi`; `"Elysia's mom"` → `ElysiaMom` if the scene has it, else `mom`.

Scene counts (read from the `.tscn` files): Kay 25 backgrounds / 10 characters, Elysia 28 / 10, Ulyn 27 / 9.

Related: [[Story Player]], [[Routes.base]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

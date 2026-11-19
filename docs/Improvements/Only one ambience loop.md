---
type: improvement
area: Content
priority: Low
effort: Medium
status: Todo
system: "[[Story Audio]]"
tags: [project, improvement]
---

# Only one ambience loop

System: [[Story Audio]]

## Problem
`StoryAudio.AMB` has a single loop, `Bedroom`. SchoolChatter, Class, Cafeteria, Road and school are commented out, so school scenes in all three routes have no background sound.

## Suggested fix
Add the loops to `Assets/audio/amb/`, uncomment them in `AMB`, and set `amb` on the scene-opening nodes.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

---
type: improvement
area: Bug
priority: High
effort: Small
status: Done
system: "[[Overwater]]"
tags: [project, improvement]
---

# Overwater counts stopping far below the line as right

System: [[Overwater]]

## Problem
`_judge()` in `Scenes/Minigames/overwater.gd` returns `"right"` whenever the player poured at all and didn't go past `line + 0.06`. Releasing below the line doesn't end the game (`release()` only judges at `>= line − 0.06`), but when the timer runs out, or the player presses "Leave it" / Escape, `_judge()` still says `"right"`.

Trigger: tap Space once (soil 0.35 → ~0.36), wait 10 s. Result is `right`, although the soil is far under the 0.6 line. Story/README describes `right` as "stopped near the line".

## Suggested fix
Only return `"right"` when `absf(soil.value - _line) <= TOLERANCE`. Decide what "poured, but too little" means for the story (probably `left_it`, since the soil was already damp) and add a case to `Tests/test_new_minigames.gd`.

## Fixed
`_judge()` returns `right` only within `TOLERANCE` of the line. Pouring too little counts as `left_it`. Covered in `Tests/test_new_minigames.gd`.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

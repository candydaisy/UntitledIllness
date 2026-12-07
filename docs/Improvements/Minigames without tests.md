---
type: improvement
area: Code health
priority: Medium
effort: Medium
status: Done
system: "[[Tests]]"
tags: [project, improvement]
---

# Minigames without tests

System: [[Tests]]

## Problem
`Tests/test_new_minigames.gd` covers Overwater, The Version and Type and Delete. Get Up, Slime Maze and Ninety Unread have no tests, and neither do the mode rules (locks, timers, ending thresholds) or [[Save Game]] round-trips. The Overwater test also missed [[Overwater counts stopping far below the line as right]].

## Suggested fix
Add headless tests in the same style: drive each minigame with fake input and assert its result; build a tiny graph per mode and assert locks, timeout picks and ending secrets.

## Fixed
`Tests/test_new_minigames.gd` now also covers Get Up, Slime Maze, Ninety Unread and the short-pour Overwater case. New `Tests/test_modes.gd` covers locks, timeout picks, `real_text` flags and a save round-trip.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

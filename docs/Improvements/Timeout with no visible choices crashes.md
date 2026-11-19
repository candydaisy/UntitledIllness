---
type: improvement
area: Bug
priority: Medium
effort: Small
status: Todo
system: "[[Story Player]]"
tags: [project, improvement]
---

# Timeout with no visible choices crashes

System: [[Story Player]]

## Problem
If every choice on a timed or call node is hidden by `requires`, `current_choices` is empty. `_start_choice_timer` then reads `top.position` with `top == null`, and when the timer runs out `StoryMode.timeout_choice` returns `choices[0]` on an empty array. Both error out and the story stops.

No node in the current stories triggers this, but nothing in `_validate()` stops a writer from creating one.

## Suggested fix
In `_show_choices`, if `current_choices` is empty, skip the timer and fall through to `next` (or push an error naming the node). Add a warning to `_validate()` for choice nodes where every choice has `requires`.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

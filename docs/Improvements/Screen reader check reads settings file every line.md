---
type: improvement
area: Performance
priority: Low
effort: Small
status: Done
system: "[[Accessibility]]"
tags: [project, improvement]
---

# Screen reader check reads settings file every line

System: [[Accessibility]]

## Problem
`Accessibility.screen_reader_on()` calls `get_mode()`, which loads `user://settings.cfg` from disk on every call. It runs once per line, on every `Accessibility.focus()`, and on every card spawned in [[Ninety Unread]]. Cheap on desktop, but avoidable disk reads on web and Android.

## Suggested fix
Cache the mode in a static var, load it once, and update the cache in `set_mode()`.

## Fixed
`Accessibility.get_mode()` reads the settings file once and caches it; `set_mode()` updates the cache.

---
Back to [[Home]] · [[System Map.canvas|System Map]]

---
type: overview
updated: 2026-11-19
tags: [project, overview]
---

# Overview

## The main idea

**Untitled Illness** is a Godot 4.7 visual novel about high school students who look fine and aren't. You play the same school week from inside one student's head: Kay (who helps everyone and tells no one), Elysia (who performs a "version" of herself), or Ulyn (who stays busy so he never has to go home). There's no winning or losing. Each character has their own hidden meters, and they change how the game *feels*: the screen greys out, text slows down or rushes, honest answers lock, thoughts get cut off or rewritten. It's an awareness project, not a diagnostic tool.

## Main flow

See [[Main Flow.canvas|Main Flow]].

1. [[Splash Screen]] → [[Title Menu]].
2. Play → [[Character Select]] → a character's story scene.
3. The [[Story Player]] plays the route's `flow_graph.json` line by line. The route's [[Story Modes|mode]] reacts to every choice.
4. Along the way: choices (some timed or locked), phone calls, details to notice, and short [[Minigames.base|minigames]].
5. The meters pick one of three endings (A/B/C), then back to the title.

## Key numbers

| | Kay | Elysia | Ulyn |
|---|---|---|---|
| Story nodes | 1228 | 868 | 569 |
| Choice nodes | 44 | 32 | 21 |
| Meters (start) | weight 55 | mask 60, energy 60 | busy 60, unsaid 50 |
| Minigames | 2 (3 uses) | 2 | 2 |
| Thai entries | 1228 | 868 | 569 |
| Voice files | 1131 | 796 | 0 |

Engine code: about 2,000 lines of GDScript in `Scripts/StoryEngine/`, plus about 900 in menus and 900 in minigames. 10 headless tests.

## What works well

- **One engine, three ways to play.** All story logic lives in [[Story Player]]; a new character only needs a [[Story Modes|mode]] and a JSON file.
- **Writers don't touch code.** Stories are JSON (edited in [[TTFUI]]), and debug runs warn about every broken link, unknown name or bad translation.
- **Accessibility is built in.** Screen-reader speech for things only visible on screen, longer timers, keyboard shortcuts for everything.
- **Language switch mid-scene** without losing your place ([[Translations]]).
- **Mechanics carry meaning.** Self-editing lines, cut-off thoughts and minigames say things about the characters that dialog alone wouldn't.

## Where it falls short

See [[Improvements]]. In short: one minigame scores wrong ([[Overwater counts stopping far below the line as right]]), Ulyn isn't voiced, school scenes have no ambience, and half the minigames and all the mode rules have no tests.

---
Back to [[Home]]

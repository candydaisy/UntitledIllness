---
type: system
side: engine
module: PhonePopup
lines: 108
source_path: "Scripts/StoryEngine/phone_popup.gd"
tags: [project, system, engine]
---

# Phone Popup

`Scripts/StoryEngine/phone_popup.gd` · **108 lines**

An incoming-call panel shown instead of the choice buttons on nodes with a `call` key. The node's choices become the phone's buttons (e.g. Decline / Answer).

- 420 px wide, placed 120 px from the top, black at 85 % over the character's panel style.
- Pulses to 1.03× every 0.6 s while ringing; a ring bar shrinks from 380 px as time runs out.
- Locked choices show at 35 % opacity and can't be pressed.
- Only [[Ulyn route]] uses calls today (4 call nodes), ringing 6 s; ringing out picks the `neutral` choice.

Related: [[Story Player]], [[Ulyn route]]

---
Back to [[Home]] · [[System Map.canvas|System Map]]

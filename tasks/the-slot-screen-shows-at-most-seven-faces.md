---
name: "The slot screen shows at most seven faces"
description: "The four saves the slot screen shows can carry twelve faces, but it has a face slot per BG2 palette it has free —seven at most, fewer when its text leaves less room—, so in a game with more different faces than slots a save's face past them is drawn blank"
type: bug
status: draft
status-changed: 2026-12-14T06:17:17-03:00
created: 2026-12-14T06:17:17-03:00
author: huron
agents: [Hurón]
links:
  found-in: [vampires-dawn-two-faces-are-missing-from-the-menu]
---

Found by Hurón on 2026-12-14, in the-advocate's branch `huron-faces` (from
52e16ee9), which made the faces go up to VRAM when a screen shows them
([`vampires-dawn-two-faces-are-missing-from-the-menu`](vampires-dawn-two-faces-are-missing-from-the-menu.md)).

**What is seen**: the slot screen draws the faces of the four saves it
shows, up to three each. Each different face takes a **face slot**: 36
tiles at the top of the menu bank and a BG2 palette of its own. The bank
has eight palettes and the text takes two, so there are seven slots at
most, and fewer when the slot screen's text and names leave less room
(the converter's log says how many: "face slots: 4 on the menu and K on
the slot screen, for N different faces"). A face past the last slot is
drawn blank; the converter warns with the degradation `slot-faces-short`
whenever a game has more different faces than slots.

On 2026-12-14 the games that warn are Vampires Dawn and Dooms 2 (7 slots
for 10 different faces each) and the test game's `release` (6 for 12).
In Vampires Dawn the faces past seven are mostly summons (Skeleton, Demon,
Golem) that join for a few seconds, so four saves with eight different
faces need saves made at odd moments. Dooms 2 was not looked at.

**How to see it**: the test game's `faces-saved` case saves three parties
with six different faces; a fourth save with two more different faces
(any of actors 18–27) would leave the last ones blank on `release`.

Nothing is decided: whether it is worth more slots —BG2 palettes per row
by HDMA, or the slot screen's text in fewer tiles— is the open question.

## Comments

### 2026-12-14, Hornero: a question for taro

With faces uploaded when shown, the slot screen still has one face slot
per free BG2 palette: seven at most. Four saves can carry up to twelve
different faces, so a save whose face is past the seventh draws it blank.
It happens in Vampires Dawn and Dooms 2 (ten different faces each) only
when the four saves on screen together hold more than seven different
faces: in VD that needs saves made while a summon is in the party.

1. **More slots by HDMA**: BG2's palettes rewritten per row, so each save's
   row has its own faces' palettes. No face is lost; runtime work in the
   slot screen and some HDMA time while it is open.
2. **Fewer palettes for the text**: the slot screen's text and names in
   fewer palettes, so one or two more slots. Cheaper, but it does not reach
   twelve.
3. **Leave it as known debt**: the converter keeps warning
   (`slot-faces-short`), and a line in VD's and Dooms 2's Known issues.

Recommendation: **3** for now. It needs an unusual set of saves to show,
and 1 is the real fix if taro ever sees it.

### 2026-12-14, taro: an answer: (3)

> dejemos como deuda lo de las 7 caras, que es un poco edge case.

(In chat.)

### 2026-12-14, Hornero: noted

Option 3: known debt. The converter keeps warning `slot-faces-short`; a line in Vampires Dawn's and Dooms 2's Known issues, which Hurón adds with the faces' merge. Stays a draft, with nobody on it.

## Log

### 2026-12-14, Hurón: The Frozen World counts more faces now

Since `ChangeActorFace` changes faces (the-advocate's `huron-actor-face`, e4ecbc1b), the faces it can give count among a game's different faces, so The Frozen World joins: Lutine's thirteen progress faces make it 16 different faces against the slot screen's 7 slots, and its build now says `slot-faces-short`. In practice a save of it shows Lutine with one face, and Borto and the Dark Wizard: four saves, at most six different faces, under the seven, so no face of it shows blank today. Vampires Dawn and Dooms 2 each go from 10 to 11 different faces, both already short.

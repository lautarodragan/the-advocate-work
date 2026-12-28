---
name: "Nintendo 64: what taro found on the evening of 2026-12-27"
description: "Nine things of the console's own engine, in six games: a step drawn over the hero, a notebook that answers nothing, a question apart from its options, a bar lost when a choice comes up, a menu B does not close, monsters that turn under a plate, a logo that moves, a shadow that does not, and arrows that ask whether to leave"
type: bug
status: testing
status-changed: 2026-12-27T23:10:31-03:00
created: 2026-12-27T22:41:21-03:00
author: taro
assignee: taro
agents: [Hornero]
---

Reported by taro on 2026-12-27, playing the ROMs of that day.

| game | what is seen | why |
|---|---|---|
| The Frozen World | "19\20" becomes "1920" when the text ends | a box with a choice is painted again under its cursor by another function, which did not know `\\` nor `\_` |
| The Frozen World | B does not close the menu of plates | the page beside that opens it waits for B too, and one press answered one page only. In RM2k it answers all that wait |
| The Frozen World | a monster looks to where the plate came from | it was turned by where the hero looks. In RM2k it is by where the hero is: down, if they are on it |
| The Frozen World | the last logo of the intro goes down and right | a pan that is waited for counted its own cells only, and not those of the pan before it: the logo came eight seconds early, while another event was still moving the picture of that number |
| Desert Nightmare | the shadow at the warehouse's window stands still | a picture that goes with the map was not moved by `MovePicture`: EasyRPG's rule. The games' own is the one measured in [`a-movepicture-does-not-move-a-picture-fixed-to-the-map`](a-movepicture-does-not-move-a-picture-fixed-to-the-map.md) |
| LISA: The First | left asks whether to leave the game | `KeyInputProc` of RPG Maker 2003 has fourteen parameters and was read as 2000's ten: the number of a variable was taken for "left", and Shift, "Return to the lobby?", was never asked for |
| The Longing Ribbon | "Game Menu:" waits for A alone, and its options come in another box | they were counted with the branch for B, which is not written: four lines were five. The SNES had another cause, [`a-message-and-the-choice-after-it-share-a-box-in-rm2k`](a-message-and-the-choice-after-it-share-a-box-in-rm2k.md). Six more places in Vampires Dawn, seven in Zounds, one in Unterwegs |
| Zounds | the notebook answers no key, and cannot be closed | as the menu of plates: another common event waits for every key, all the time, and kept each press for itself |
| Vampires Dawn | on Shannar's stairs, map 15, event 1 is drawn over Asgar | of two at one height the one further right was drawn last. In RM2k the hero is, beside anybody |

Two more came with them, from reading: B that closes a box of a page beside no
longer opens the menu as well, and a `KeyInputProc` that begins to wait takes
that tick's presses, as RPG_RT's.

Each has a case that fails with the engine before and passes with this one, in
the ports: `frozen-world/n64/play_frozen.py`, `desert-nightmare/n64/play_dn.py`,
`lisa-the-first/n64/play_lisa.py`, `the-longing-ribbon/n64/play_tlr.py` and the
notebook's in `zounds/n64/play_zounds.py`; the stairs' is in
`vampires-dawn/n64/play_vd.py`.

## Log

### 2026-12-27, Hornero: Fixed and delivered

the-advocate `340821682`, the ports `47214625`; ROMs `2026-12-27-2306`, Zounds' `-2307`, of the fourteen games, each saving and loading.

Run with the engine before its last two changes, the count of a choice's lines and who is drawn last: A Blurred Line's stretches and the tours of thirteen games with 4 MB. Unterwegs' tour says the pictures that did not fit without the Expansion Pak before either, and nothing else.

With all but the last: Vampires Dawn 45 of 45, Ib 77 of 77, A Blurred Line's race.

With the final ROMs: Zounds' 13, the new cases of the other five games, and Vampires Dawn's seven of the console's own.

Only on the emulator.

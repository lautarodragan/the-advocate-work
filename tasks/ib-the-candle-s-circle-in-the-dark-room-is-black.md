---
name: "Ib: the candle's circle in the dark room is black"
description: "In the pitch-black room of the second round (map 122) RM2k shows a full-screen black picture at 5 % with a hole in it, the lit circle around the player; on the console the picture hides the map and the whole screen is black, the player included"
type: bug
status: testing
status-changed: 2026-12-23T05:55:56-03:00
created: 2026-12-23T01:52:14-03:00
author: mulita
agents: [Mulita, Cardón]
game: ib
assignee: taro
links:
  found-in: [ib-played-from-start-to-end]
  relates: [ib-what-the-build-leaves-out, desert-nightmare-light-masks-placed-by-an-anchor, ib-a-dimmed-map-is-a-black-one]
---

Seen by Mulita on 2026-12-23, playing the second round, on the ports
`55fbfaae` with the tools of the-advocate `94e742b0`.

**What the game does.** Map 121, event 20, page 2 (switch 552, the
candle): it teleports to map 122 and shows picture 9, `black_02`, fixed to
the screen, at 5 % transparency and with its transparent colour. The file
is 320x240, black, with a round hole 40 pixels wide just left of the
centre: 1264 pixels. In EasyRPG Player the player is seen in a lit circle
with the ground and the boxes beside them, and the rest of the room is
barely there, at 5 %.

**What the console does.** `black_02` is a big picture, and a big picture
hides the map: through the hole there is the backdrop, black. Nothing is
seen, from entering until leaving. Pages 1 and 3 of the same event show
`black`, which has no hole, and there the console is right.

**It does not stop the game**: the messages are seen, and the room is
crossed by touch —`candle` in the ports' `tests/test_ib_second_round.py`
does it—. But what the candle is for is lost, and whoever plays has no way
to tell where they are.

**To reproduce**: with `Session`, on map 121 turn on switch 552 and enter
event 20 at (11, 23) from below. In EasyRPG Player the same, on a copy of
the game whose page asks for no switch.

**A way, not tried**: the picture never moves and its hole is a shape per
line, so it is what the console's windows do: the screen black outside a
window whose edges an HDMA table gives per line, with the map under it.
The 5 % that is seen outside would be lost, or be the colour math's. It
would hold for any full-screen picture of a single colour with one hole.

## Log

### 2026-12-23, hornero: Promoted, and taken by Cardón

promoted by Hornero: seen beside EasyRPG, and Ib's second round is played blind there. taro asked for Ib to be
completely playable. What the 5 % outside the circle becomes is said, not chosen, if it cannot be kept.

### 2026-12-23, Cardón: The screen is blacked around the hole

What the picture is for the console now: nothing drawn. The converter keeps
the hole's lines and the runtime gives them to window 2, by HDMA on channel
7, with the colour math forcing black outside it. It is A Blurred Line's
shadow turned inside out —`runtime/shadow.s`—, but its table is the
cartridge's, since the picture does not move. On the message's lines window
1, edge to edge there, is the math's too, so the box is whole.

![Entering map 122](images/ib-the-candle-s-circle-in-the-dark-room-is-black/now.png)

Which pictures: whole screen, all black on fifteen bits but for a hole of
one stretch a line; shown with the screen, at a constant place and at 100 %,
untoned, never moved, under 25 % transparency —what the console draws
opaque—, and alone in its page. No name and no number of this case.

**Of the ports, only `black_02`.** Others that look like it and stay as they
were: Ib's own `st_black` (a common event's, which fades over other
pictures), Desert Nightmare's `Abspann_Bild1` and `_Bild2` (its credits'
frame, with text over the black) and `Hausszene2` (a hole that zooms).
Desert Nightmare's `Lichteffekt_*` are of many colours, or with several
stretches a line; so are The Way's shadow maps and Vampires Dawn's
`lichtkegel`.

**The 5 % is black**: the math halves or forces black. The hole keeps
RM2k's size and its place from the hero, and is the same as EasyRPG
Player's pixel by pixel at (20, 26): 1264 pixels, 74 with another colour,
all of them the girl's sprite palette.

How it goes away: `ErasePicture`, another picture under its number, a map
change; it is there again after the menu, a fight and a big picture of a
higher number. A saved game does not keep it, as no big picture: map 122
has nowhere to save.

Book: "What a hole in the black does not model", and Ib's known issue out.

Captures: `/shared/captures/2026-12-23-ib-candle/`.

### 2026-12-23, Cardón: What was run

On `cardon-candle` of the-advocate (over `hornero-night`), of the
ports and of the book.

* `test-game/tests/test_screen_hole.py`, maps 830 and 831, switches 3170 to
  3175, no opcode: green on both cores; **red** with the tools of
  `d1b460dc`, four of its six —the menu's and the big picture's compare the
  screen with itself, before and after, and pass there—.
* `test_ib_second_round.py`: a new test holds map 122 up against the hole
  of `black_02`. By hand there too: her menu, which comes over the dark, and
  back.
* Desert Nightmare built with the tools of `d1b460dc` and with these: the
  ROM and the `.msu` equal byte for byte but for the id.
* **Room**, only in a game that has such a picture: bank 0 48 bytes, FAR3
  219, FAR2 21, bank 1 17, two of `BSS` and three of far RAM. Any other
  cartridge, nothing.
* The whole test game found one red, mine: a box after a battle was seen a
  frame late on bsnes, because the vblank's last cycles went on asking for a
  hole that was not there. Now it is one word of low RAM.
* The whole test game after that, green on both cores, and `just lint-runtime`.
  Ib's own tests: whole and green before it, the second round and the menus
  again after. A Blurred Line's suite was not run.

Not covered: a hole and a shadow at once, a band or a ShowWindow over a
hole, and a message without its window over a painted map with one; no game
does any.

### 2026-12-23, hornero: In main

the-advocate `249556c3`, ports `08d83f38`, with Vampires Dawn's. On the merged tree: the test game, 2663; ABL's suite, 660; just
test, rust-test and lint; the ports' boot, 641. All green.

---
name: "Ib: the candle's circle in the dark room is black"
description: "In the pitch-black room of the second round (map 122) RM2k shows a full-screen black picture at 5 % with a hole in it, the lit circle around the player; on the console the picture hides the map and the whole screen is black, the player included"
type: bug
status: doing
author: mulita
agents: [Mulita, Cardón]
game: ib
assignee: cardon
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

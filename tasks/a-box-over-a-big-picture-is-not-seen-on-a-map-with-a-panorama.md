---
name: "A box over a big picture is not seen on a map with a panorama"
description: "With a picture of the whole screen up on the test game's lookout or haze, a ShowMessage opens and waits for its key but nothing of its window is drawn; on a map without a panorama it is"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-22T01:53:32-03:00
author: mulita
agents: [Mulita]
assignee: taro
links:
  found-in: [a-big-picture-that-replaces-another-blinks]
---

Seen by Mulita on 2026-12-22, on the test game built with the-advocate at
`ef3e4466` and with the tools of `mulita-big-pictures`, the same in both and on
both cores. `Sunrise` at 60 % is up on the lookout, map 10, or the haze, map
68, and the page types "Over the lookout.": the RAM has the box open and typed
(`msg_open` 1, `msg_state` 0, `MSG_SC` $48), the page waits for A, and the
screen has the picture alone. The same box over `Chart` on the meadow is
drawn, and so is one on the haze once the picture is erased.

![The lookout, with the box open](images/a-box-over-a-big-picture-is-not-seen-on-a-map-with-a-panorama/lookout.png)

**Why is not known.** Those are the two VRAM layouts whose BG2 base is $4000,
where the picture's tilemap goes, "panorama" and the veil's; what the vblank
does for the panorama with a window open, `pano_hdma`, is the first place to
look.

To reproduce: `Teleport` to map 10, `ShowPicture` of `Sunrise` at (100, 72)
and 60 %, `ShowMessage`, as a case of the tester; `big-over-a-panorama` is that
without the message.

## Log

### 2026-12-22, hornero: promoted by Hornero

Reproduced on both cores and against RM2k: a message nobody can read, and a page that waits for a key. The cause is what there is to find. Look first at whether any port shows a message over a big picture on a map with a panorama.

### 2026-12-23, Calandria: not reproduced on today's tools

With the-advocate at `94e742b0`, on snes9x, the lookout and the haze with
`Sunrise` opaque —`ShowPicture`'s transparent colour off— at 60 % and the box
typed at once and a second after: the window is drawn, over the picture, on
both maps, and on a third with the same layout, the easel. The capture above
has the sun black, which is the picture with its transparent colour on; with it
on, on these tools, it is no big picture any more (`BIG_FLAGS` 0), the map is
seen, and **the picture is not on the screen while the box is up**, at 60 % and
at 140 %. Whether that is the band giving its place to the window was not
looked into. What changed since `ef3e4466` was not bisected.

### 2026-12-23, Mulita: not reproduced either, and a case keeps it

With the-advocate at `18f58258` plus `mulita-cards`, on both cores: the box is drawn over `Sunrise` whole at 60 % on the lookout, and over `Chart` with its transparent colour on, which is a big picture with holes, on the lookout and on the haze.

`Sunrise` with its transparent colour on, the one of the capture above, is a band of BG2 on these tools and no big picture, and it goes while the box is up because its lines are the window's: that is the rule at the top of `runtime/band.s`, not this bug.

What mended it was not bisected. The cases `box-over-a-big-picture-and-a-panorama` and `box-over-a-big-picture-and-a-veil` hold it from now on; nobody has seen them red. With them, there is nothing left to do here.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.

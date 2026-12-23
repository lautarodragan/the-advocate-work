---
name: "Alter Aila: Heaven and Heaven Kingdom do not fit VRAM"
description: "Maps 226 \"Heaven\" (280x200 cells) and 228 \"Heaven Kingdom\" stop the converter: no layout leaves room for the message window on the first, nor for its mode 1 panorama on the second"
type: bug
game: alter-aila
status: draft
status-changed: 2026-12-15T14:21:26-03:00
created: 2026-12-15T14:21:26-03:00
author: calandria
links:
  found-in: [alter-aila-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` and the ports `814eebb4`. The only two of
the game's 302 maps the converter stops on, with all of them in one
cartridge; the survey left them out.

* **Map 226 "Heaven"**, 280x200 cells with a panorama: 859 background
  tiles, 795 sprite tiles (45 characters, 104 NPCs with a CharSet of 120
  events) and 222 above the hero. The panorama already goes black
  (more than 1,024 distinct tiles to flatten, 428 in mode 1), and then

      map 226: this map can't carry a message window: it spends 859 background tiles, 795 sprite tiles and 222 upper tiles, and there is no layout that leaves 8 KB of tiles plus 2 KB of tilemap for the window

* **Map 228 "Heaven Kingdom"**, under 226 in the tree:

      map 228: there is no layout for a panorama in mode 1 that holds 245 background tiles, 252 sprite tiles, 272 upper tiles and 750 panorama tiles

  Flattened it would spend 1,023 tiles in mode 3, where the layouts
  leave 448.

**To reproduce**: `just build` in the survey's project, without them in
`[maps] excluded`; the stop is the converter log's last line.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: it matters only if Alter Aila is ported (the start page is the range and ChangeClass drafts, already in todo, plus the game itself), or it needs a design against the hardware's limits; it waits for taro's decision to port the game.

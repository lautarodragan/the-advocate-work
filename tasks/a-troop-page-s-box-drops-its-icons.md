---
name: "A troop page's box drops its icons"
description: "A box a troop page shows draws no ExFont icon, as it draws no Latin-1 letter: the battle composes it with the text screens' glyphs, and the event compiler writes it without letters"
type: feature
status: todo
status-changed: 2026-12-16T11:19:32-03:00
created: 2026-11-02T07:16:46-03:00
author: huron
agents: [Hurón, cardon, Tijereta]
links:
  found-in: [rm2k-s-exfont-icons-in-names-and-texts]
---

Seen by Hurón on 2026-11-02, the-advocate `huron-exfont` (on top of
244f4013), while doing
[`rm2k-s-exfont-icons-in-names-and-texts`](rm2k-s-exfont-icons-in-names-and-texts.md).

**What is seen**: in Zounds, a box a troop page shows —the common event
of the prize, "Objeto Especial $dVeneno x1", called from 144 troop pages—
shows "Objeto Especial Veneno x1": the icon is left out. The same box on
the map draws it. Zounds' release build lists them in
`build/release/degradations.json` as `letter-plain` losses with a `troop`,
"the icon $d as nothing" (and `$K`, `$g`).

**Why**: the troops' window carries no letter —`Window` for the troops in
the event compiler, `carrying(&[])`— because the battle draws their boxes
with the text screens' glyphs and not the message window's. Since
2026-11-02 the text screens' tables do carry icons: the ones the
database's items and skills use, after `TL_FIGURE`'s place, a byte each
from 129 (`ICON_GLYPH_FIRST` in `rm2k-snes-screens`). So the troops'
window could carry those same halves at those same indices, if the event
compiler knew the screens' list —it is decided by the screens stage, after
the compiler runs—, and a troop box's icon that is not an item's or a
skill's would still be dropped. The Latin-1 letters the same way, once the
text screens carry any.

To reproduce: build Zounds' release and grep its `degradations.json` for
`"the icon` with `"troop"`.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: the troops' window carries no letter (`Window`'s
doc and `carrying(&[])` in `rm2k-snes/events/src/messages.rs`), while the
text screens carry the database's icons from `ICON_GLYPH_FIRST`
(`rm2k-snes/screens/src/items.rs`). An icon RM2k draws is dropped: towards
RM2k with nothing to choose. What makes it awkward —the compiler runs
before the screens decide the list— is easier once the stages are
functions in one process
([`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md)),
so it relates to it.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, tijereta: Not done in this series: back to todo

Looked at on 2026-12-15 with the-advocate 26846bf1 and left for another
pass: the rest of the series took the time, and this one is not a small
change. What I found, so the next one does not measure it again:

* The list of icons the text screens carry is a function of the
  database alone —`texts::screen_icons` in rm2k-snes-screens: the icons
  in the items' and skills' names, descriptions and using messages—, and
  whether they are carried at all is `font.has_exfont()`. So the
  converter can know it **before** the event compiler runs, where it
  builds the troops' window (`Compiler::new` in
  `rm2k-snes/convert/src/compiler.rs`): the stage order is not what
  blocks it.
* The screens put the halves at glyph `ICON_GLYPH_FIRST` (97) on, two
  per icon in the list's order (`glyphs_after` in `screens/src/items.rs`);
  a byte is its glyph plus 32 (`ICON_CODE_FIRST` in mapdata's `emit.rs`).
  `Window::carrying` hands out indices from `CONSOLE_GLYPHS` (96) in
  order, so the troops' window would need a variant that starts at 97
  and carries exactly those halves.
* What I did not get to settle: `pair_first` puts the boxes' pairs right
  after the carried letters, `PAIR_FIRST` plus their count, which assumes
  they start at 96; starting at 97 they would overlap the first pair by
  one. And whether the battle's text table, when it draws a troop box,
  has the icons' halves loaded where the items' list has them —it should,
  the list draws icons since 2026-11-02, but no test shows a troop box
  with one—. The test game's database has no icon, nor a font with the
  ExFont chosen, so a ROM test needs both.

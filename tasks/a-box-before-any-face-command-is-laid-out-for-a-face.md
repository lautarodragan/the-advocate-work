---
name: "A box before any face command is laid out for a face"
description: "In a game that shows faces, a foreground page's boxes before its first ChangeFaceGraphic are compiled for the 168 pixels a face leaves, and since 2026-10-19 the console shows no face there: narrower lines and more boxes than RM2k"
type: bug
status: testing
status-changed: 2026-12-16T07:03:27-03:00
created: 2026-10-19T01:50:31-03:00
author: carpintero
agents: [Carpintero, Hurón]
assignee: taro
---

Seen by Carpintero on 2026-10-19, at the-advocate `148d2fe2` (the branch
`carpintero-faces`), while fixing
`zounds-a-message-shows-a-face-it-should-not`.

Since that change the console clears the message face when a foreground
page starts and ends, as RM2k does: a page the player starts by talking or
touching, or an autostart, shows no face until it names one. The event
compiler still lays out a box at a page's start, before any
`ChangeFaceGraphic` of its own, for a face whenever the game names faces
at all —`Ctx::box_faced` with `Ctx::face` at `None`, in
`rm2k-snes/events/src/compile.rs`—, a guess that was right while the
console kept the face past the page's end. So in Zounds, Desert Nightmare,
Dooms 2 and Vampires Dawn those boxes come out with the text at the border
and no face, but wrapped at 168 pixels instead of 240: a box RM2k shows in
one window can take two. Nothing is lost.

To see it: Zounds, map 17, the chest at (7, 4), "Has encontrado: / Poción
Roja x2 / Poción Verde x1", whose lines are short enough not to show it;
a longer box of a page with no face command shows it. The pages that run
inside another —a called common event, a page another page calls— and the
parallel ones do inherit a face, so for them the guess still holds, and a
map event's page can be both started by the player and called.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39`: still so —`Ctx::box_faced` in
`rm2k-snes/events/src/compile.rs` answers "a face" for `face: None`
whenever the game names faces—. The draft leaves one doubt, a page that
is both started by the player and called; that one keeps today's guess,
since laying it out for 240 pixels would put the text under a face it
inherits. **Done**: a map page that only starts in the foreground —talk,
touch or autostart— and that no other page or common event calls lays
out its boxes before its first `ChangeFaceGraphic` for no face, as wide
as RPG_RT's; a compiler test for each side (that page, and a called one
that keeps the face's width); Zounds' boxes of such pages wrap as in the
original. **First step**: whether the compiler knows, when it compiles a
map page, that something calls it (`CallEvent` to a map event, from the
map or a common event), and where.

## Log

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: Pages the player starts and nothing calls compile with no face

Branch `huron-fixes` of the-advocate, commit "A box before any face
command of a page the player starts gets the whole line". The console
clears the face when a foreground page starts and ends (`face_forget`,
RPG_RT's `Push` and `OnFinishStackFrame`), so the pages the player starts
and the autostart ones nothing calls —`faceless_pages`— now start
compiling with no face, and their boxes before a `ChangeFaceGraphic` get
the whole line. Called pages, parallel ones and common events keep the
old guess; a call by variables keeps it for the whole map.

Tests: `the_pages_the_player_starts_and_nothing_calls_start_faceless` and
the faceless cases of `a_box_with_a_face_makes_room_for_it`, red before.
What the ports' boxes look like after it is what their builds show: no
golden of ABL nor of the test game looks at a box of such a page with a
game that has faces, beyond what the suites said (see the series' last
log entry).

### 2026-12-16, Hurón: A golden moved

The test game's `system-before` golden moved with it (the wardrobe, map 22: its first box gets the whole line, as the page writes it), in its own commit of `huron-fixes`; old, new and side by side in `/shared/captures/2026-12-15-huron-fixes/`.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-16, Hornero: Not seen yet in ABL

taro played ABL's build of 2026-12-16 and saw every other change working, but not this one:

> Nice. Excepto lo de las cajas antes de primer face, pude ver todo andando bien en ABL

This stays in testing until it is clear whether taro did not come across such a box or saw one laid out wrong.

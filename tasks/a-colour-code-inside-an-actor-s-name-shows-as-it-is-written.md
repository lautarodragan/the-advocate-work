---
name: "A colour code inside an actor's name shows as it is written"
description: "RPG_RT reads the escapes of a name \\N[n] writes into a message; the console hands the name's letters as they are, so The Longing Ribbon's battle menu says \\C[6]Not Learned"
type: bug
game: the-longing-ribbon
status: testing
status-changed: 2026-12-23T06:27:55-03:00
created: 2026-12-18T05:29:33-03:00
author: tijereta
agents: [Tijereta, Aguará]
assignee: taro
links:
  found-in: [the-longing-ribbon-its-battles-are-skipped]
  found: [a-name-in-a-showwindow-is-cut-to-one-letter, an-icon-in-an-actor-s-name-is-dropped-from-a-message]
---

Found by Tijereta on 2026-12-18, in The Longing Ribbon's first battle, at
the-advocate `b6e7527a` (branch `tijereta-battles`).

![the cartridge](images/a-colour-code-inside-an-actor-s-name-shows-as-it-is-written/cartridge.png)
![RPG_RT under Wine](images/a-colour-code-inside-an-actor-s-name-shows-as-it-is-written/original.png)

**What was seen.** The menu's second and third options are `\N[2]\N[3]\N[4]`
and `\N[5]\N[6]`: the game writes them with `ChangeHeroName`, `\C[6]Not Lea`
and `rned`, `\C[11]Heal`, in pieces of twelve letters, the most the editor
takes. RPG_RT expands `\N[n]` before it reads the text's escapes, so the
colour is applied; a code can even be cut across two names, `\C[11]Heal \`
and `C[0]partiall`, in the game's own menu. The console's composer hands a
renamed actor's letters out of the text table one by one, and each is drawn.

A name no `ChangeHeroName` changes is baked into the box's text by the
converter, and its escapes are read with the rest.

**How many**: The Longing Ribbon's names in common events 4, 13 and 17 —its
battles' menus, its upgrades and "View Stats/Techniques"—. No other port
renames an actor with a code.

**To reproduce**: in the ports' `tests/`, the golden
`longing-ribbon-battle-menu.png`.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

The names a cartridge can give are known when it is built, so their codes
could be read then; a code cut across two names could not, but by looking at
how the text puts them together.

### 2026-12-18, Hornero: Promoted to todo

Promoted by Hornero: seen beside RPG_RT, and the fix goes towards it. The codes whole inside one name first; one cut across two names is research.

### 2026-12-23, Aguará: The ROM reads the codes as the letters come out

On branches `aguara-names` of the-advocate, the ports and the book, from
`hornero-night`.

**What RPG_RT reads after the expansion**, by EasyRPG's source: `\N[n]`, `\V[n]`
are expanded in one pass (`ApplyTextInsertingCommands`), whose result is not
expanded again; everything else, `\C`, `\S`, `\.`, `\|`, `\!`, `\>`, `\<`, `\\`,
is read when the box is typed. So a name's escapes are the box's, and one can
be cut anywhere. No line is wrapped for a name's length, and a code takes no
width. The menu and the battle draw a name with `TextDraw`, plain.

**What was done.** `escape_feed`, in `runtime/actor_names.s`: a backslash in a
name opens an escape, and the letters that follow, the next name's or the box's
own, go to it until it closes; then it is a control as the box's own,
`msg_control`. So the code cut across two names costs nothing more. It holds in
a box, in a choice's options and in a `ShowWindow`; a troop page's box, in one
colour, skips the codes; the text screens draw the name as it is written.

**What it costs**: 373 bytes of `FAR3` and 18 of `FAR2` on the test game's
`lint`, two of far RAM, nothing of bank 1. **And nothing in a cartridge with no
backslash in a name**, `NAME_ESCAPES`: today only The Longing Ribbon has one. A
Blurred Line, Sunset over Imdahl and Vampires Dawn are byte for byte the same
as `hornero-night` by `advocate compare`.

**A name with a colour takes the window's ink**, as a box's own colour does: a
cartridge whose only colours are in names keeps the entry now.

**Looked at**: `/shared/captures/2026-12-23-colour-codes-in-names/`, the battle's
menu beside the original. "Heal" is green there and nearly white here: the
second colour of a box, which has no entry of its own.

**And the credits** (`the-longing-ribbon-the-end-has-no-credits`): the build says
that `CreditsFull` is not drawn, on maps 40 and 44, in `converter.log` and in
`degradations.json`, as `pictures-not-drawn`. Any big picture shown outside the
screen that a move of its number would bring in is said.

### 2026-12-23, Aguará: Verified on hornero-night, to testing

the-advocate `e1ee5082` with `hornero-night` `4c2b6398` merged: `just test-game`
whole, `just lint`, `just rust-test`, and the ports' `test_longing_ribbon.py`
and `test_longing_ribbon_story.py`, green. Red first, with the runtime as it was,
on both cores: `test_coloured_names.py`. On `lint` there are left 421 bytes of
`FAR3`, 557 of `FAR2` and 253 of `FAR4`; Vampires Dawn's bank 1 keeps its 853.

**What no test covers**: a name with `\$`, `\_` or another escape a box drops; a
name in a common event's upgrades and techniques menus of the port, which were
not opened; and the ports' whole boot, which was not run.

Numbers used: map 835, switch 3180. No opcode.

**To install when merging**: `advocate`.

### 2026-12-23, hornero: In main

the-advocate `249556c3`, ports `08d83f38`, with Vampires Dawn's. On the merged tree: the test game, 2663; ABL's suite, 660; just
test, rust-test and lint; the ports' boot, 641. All green.

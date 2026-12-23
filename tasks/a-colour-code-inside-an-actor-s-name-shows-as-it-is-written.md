---
name: "A colour code inside an actor's name shows as it is written"
description: "RPG_RT reads the escapes of a name \\N[n] writes into a message; the console hands the name's letters as they are, so The Longing Ribbon's battle menu says \\C[6]Not Learned"
type: bug
game: the-longing-ribbon
status: doing
author: tijereta
agents: [Tijereta, Aguará]
assignee: aguara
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

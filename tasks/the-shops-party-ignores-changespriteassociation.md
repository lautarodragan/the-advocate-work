---
name: "The shop's party ignores ChangeSpriteAssociation"
description: "The shop's party window draws every member with the database's CharSet, not the one a ChangeSpriteAssociation gave them"
type: bug
status: wishlist
status-changed: 2026-10-16T20:41:56-03:00
created: 2026-10-15T17:24:55-03:00
author: chaja
---

Seen by Chajá on 2026-10-15, while making the party window
(`party-in-the-shop.md`), tools branch `chaja-shop-party` off `91d55d39`,
ports off `8a9ab73`.

**What is seen**: not played. The shop carries each possible member's
database CharSet (`party.rs` in `rm2k-snes-screens`), and the runtime
draws that one. In RM2k, `Window_ShopParty` draws `GetSpriteName()`, which
a `ChangeSpriteAssociation` (code 10630) changes. The cartridge keeps that
change per actor as an index into the current map's table of graphics
(`actor_gfx_read` in `runtime/menu.s`), which is not a cartridge-wide
identity the shop could look up.

**How much ABL uses it**: 212 commands in its maps, all on actors 19 and
20, the two cars (`Future3` and `BLVehicles`), which never stand in a
shop's party. The other games were not looked at.

**How to see it**: a test page that gives a party member another CharSet
with `ChangeSpriteAssociation` and then opens a shop.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
ABL never shows it and the other games were not looked at. **Done** is the
shop's party drawing each member with the graphic a
`ChangeSpriteAssociation` gave them, which needs a cartridge-wide identity
for the actor's graphic or the shop carrying the changed ones; a test page
that changes a member's CharSet and opens a shop. First step: count, in the
nine games, the `ChangeSpriteAssociation`s on actors that can stand in a
shop's party.

## Log

### 2026-11-22, Carpintero: still so, and two more games could show it

**Still so** on the-advocate `0ae40e0a`: `runtime/shop_party.s` says it
in its header —"What a member is drawn with is the database's CharSet: a
`ChangeSpriteAssociation` is not followed"—, and neither it nor `party.rs`
in rm2k-snes-screens has a commit about it since `8486ea52`, which made
the window. Not played.

Counted in the `data/` of the nine games of the ports at `89f77b4`,
maps and common events: `OpenShop` (10720) and
`ChangeSpriteAssociation` (10630) by actor.

    game                shops  ChangeSpriteAssociation by actor
    abl                    43  19: 106, 20: 106
    book-of-three          19  —
    vampires-dawn         297  1: 8, 2: 20, 11: 69
    zounds                  7  1: 9
    desert-nightmare        0  1: 16
    dooms2                  0  nine actors, 87
    el-dorado               0  1: 663
    sunset-over-imdahl      0  1: 92
    frozen-world            0  —

So the games where it can show are Vampires Dawn and Zounds: both have
shops and change the graphic of actors that join the party (all of them
are added by an `AddRemoveActors` somewhere). Zounds' nine are on
Unamë, on maps 7, 13, 17, 30 and 99 —the bed and the dream—. Whether a
shop is ever opened with a changed graphic in effect was not looked at.
No `game:` added: it would be where it was seen, and it was not seen in
any.

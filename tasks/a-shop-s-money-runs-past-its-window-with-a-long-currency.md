---
name: "A shop's money runs past its window with a long currency"
description: "The shop puts the number at a fixed place and the currency after it, with room for some two letters: Unterwegs in Düsterburg's Taler goes over the frame and is cut at the screen's edge"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T18:10:44-03:00
created: 2026-12-26T15:43:51-03:00
author: taro
assignee: taro
agents: [Tijereta]
---

Reported by taro on 2026-12-26, on Unterwegs in Düsterburg, with a screenshot saved that night at 03:50:

> No recuerdo si ya te compartí esto, pero podés ver @/shared/bug-reports-etc/uid/shop-money-over-window-border.png ?

![The shop: "0 Tale" over the frame, at the lower right](images/a-shop-s-money-runs-past-its-window-with-a-long-currency/shop-money-over-window-border.png)

**The cause, read by Hornero in the code** at the-advocate `5f5ec9c22`: `runtime/shop.s` right-aligns the number with its last digit at `TI_GOLD_POS`, a constant from `emit.rs` in rm2k-snes-mapdata, and `ti_currency` writes the term from two bytes of the tilemap further on, whatever
its length. The price of several, at `TI_TOTAL_POS`, does the same.

**What RM2k does**: `Window_Base::DrawCurrencyValue` in EasyRPG draws the term right-aligned at the window's edge, and the number right-aligned where the term starts.

**Whose terms are long**, by each port's `data/db/terms.json`: Unterwegs' and Vampires Dawn's, with a space before (` Taler`, ` Filar`), Zounds' `Billet`, The Way's `Seru` and Sunset over Imdahl's `Mark`. The rest have two letters or fewer, or none. Those four were not looked at.

## Log

### 2026-12-26, Tijereta: the term's place comes from its width, and no byte of the runtime changes

Branches `tijereta-shop-money` of the-advocate (from `46df7dd73`), the ports and the docs.

**To the cell, not to the pixel**, unlike what was asked: a cell of the text layer has one palette, and the number and the
term have a colour each, so they cannot share one. The term starts at the last cell from which it ends inside the window and
the number ends where it starts; what is left over, less than eight pixels, goes at the edge. The converter works it out,
`ti_currency_col` in `layout.rs`, and the gold and the total of several use it. With no term the number ends at the edge.

**Every other place that writes the currency**:

| place | was it right |
|---|---|
| the pause menu, `menu_currency` | no: three columns whatever the length, and the rest cut. " Taler", 26 pixels of 24, lost the end of its r. Now it starts as many cells before as it needs; one that fits did not move |
| the inn's gold window | yes: it is `DrawCurrencyValue`, to the pixel, in one palette |
| the status screen | yes: the term takes the cells it needs and the number ends before it |
| the victory's line, and the inn's greeting | yes: text one after the other |

**999999 with the longest term**: RM2k draws both right-aligned and cuts at the left whatever does not fit in its window's
72 pixels. No term reaches that here: the inn's window is made for every game, and the converter refuses a term that does
not fit beside six digits. In the shop, whose line is the whole window, both always fit.

**The test game's currency is now " Coins"**, six letters, the most that fits beside 999999 in RM2k's gold window.
`test_the_money_leaves_the_frame_alone` is red with the tools from before. From the list to how many the shop takes five
frames instead of four, with the old tools too: five letters more to typeset.

### 2026-12-26, Tijereta: the goldens, and the ports

![Unterwegs in Düsterburg's shop with 999999 Taler, inside the window](images/a-shop-s-money-runs-past-its-window-with-a-long-currency/after.png)

**No golden of the ports changes.** By `advocate compare`, the tools of `46df7dd73` against this branch's, A Blurred Line, The
Book of Three, Dooms 2, El Dorado, The Frozen World and The Longing Ribbon are the same byte for byte: a term of two letters
goes where it went. In the other seven only the three operands of `ti_compose` with the money's place change, and of those
only Vampires Dawn and Zounds open an RM2k shop. No room is taken: Unterwegs' bank 1 has the bytes it had.

**The test game's**: sixty-five goldens, looked at one by one, commit apart; only the money's pixels move. `shop-party-285`
caught a member still in colour over a vest he cannot wear, since the members arrive a frame or two after the text: the
test waits for them now.

Before and after, with 999999, in `/shared/captures/2026-12-26-the-shop-s-money/`.

### 2026-12-26, Tijereta: coded, and what was run

On the-advocate `1f098e650`, with its tools: `just test-game` 2996 passed; the ports' `just boot` 670 passed; A Blurred
Line's suite 666 passed; `just test` and `lint-rust` green. `just rust-test` had eleven reds, all of rm2k-snes-mapdata's
made-up requests, which name the geometry by hand; fixed in `800267f8f`, and that crate run again, green. The rest were
not run again: that commit is two test files.

**What no test covers**: a shop of the ports with a long term, looked at by hand on Unterwegs, Vampires Dawn and Zounds; a
shop with no term, which no game we have opens —only the crate's test of the place—; and 999999 beside the longest term
in the shop, which the test game does not reach, looked at by hand on those three.

To install when merging: `just install advocate`.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 10c9d955b, the ports 6cdaca1c.

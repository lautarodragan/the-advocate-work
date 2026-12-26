---
name: "A shop's money runs past its window with a long currency"
description: "The shop puts the number at a fixed place and the currency after it, with room for some two letters: Unterwegs in Düsterburg's Taler goes over the frame and is cut at the screen's edge"
type: bug
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-26T15:43:51-03:00
created: 2026-12-26T15:43:51-03:00
author: taro
assignee: tijereta
agents: [Tijereta]
---

Reported by taro on 2026-12-26, on Unterwegs in Düsterburg, with a screenshot saved that night at 03:50:

> No recuerdo si ya te compartí esto, pero podés ver @/shared/bug-reports-etc/uid/shop-money-over-window-border.png ?

![The shop: "0 Tale" over the frame, at the lower right](images/a-shop-s-money-runs-past-its-window-with-a-long-currency/shop-money-over-window-border.png)

**The cause, read by Hornero in the code** at the-advocate `5f5ec9c22`: `runtime/shop.s` right-aligns the number with its last digit at `TI_GOLD_POS`, a constant from `emit.rs` in rm2k-snes-mapdata, and `ti_currency` writes the term from two bytes of the tilemap further on, whatever
its length. The price of several, at `TI_TOTAL_POS`, does the same.

**What RM2k does**: `Window_Base::DrawCurrencyValue` in EasyRPG draws the term right-aligned at the window's edge, and the number right-aligned where the term starts.

**Whose terms are long**, by each port's `data/db/terms.json`: Unterwegs' and Vampires Dawn's, with a space before (` Taler`, ` Filar`), Zounds' `Billet`, The Way's `Seru` and Sunset over Imdahl's `Mark`. The rest have two letters or fewer, or none. Those four were not looked at.

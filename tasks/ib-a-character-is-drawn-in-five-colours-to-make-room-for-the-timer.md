---
name: "Ib: on 42 maps a character is drawn in five colours to make room for the timer"
description: "Where the palettes are full, the timer's digits take eleven entries of one character's palette, and it is drawn in the three to six colours left: people, pictures on the walls, Garry; on The Longing Ribbon, 27 maps. The timer could be the one that is lent colours"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T08:34:29-03:00
author: chaja
agents: [Chajá]
game: ib
assignee: taro
links:
  found-in: [frozen-world-plates-in-the-battle-are-drawn-with-other-colours]
  found: [ib-the-timer-keeps-colours-on-maps-it-cannot-run-on]
---

![What RM2k draws, fifteen colours, and what the port draws today](images/ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer/the-characters.png)

Seen in the converter's split, not yet on the screen: the picture draws each
one's CharSet with the colours its map gives it —RM2k's, the fifteen it would
have without the timer, and today's—. The log says it map by map: "to make
room for the timer, garry:6 drops to 5 colors (69.46% of its pixels)".

**Why**: `split_npcs`, in `rm2k-snes/wally/src/sprites/split.rs`, at its end.
The timer is in every map it can be running on, all of Ib's. If no palette has
room and the eight are taken, a character with a palette to itself is brought
down to what the digits leave, the one that moves the smallest share of its
pixels. It was written for A Blurred Line, whose digits ask for one or two
colours and take a character to 13 or 14; Ib's and The Longing Ribbon's System
draws them with some eleven, and nothing looks at how much is lost.
`timer_digits` can already lend the timer a palette, each colour to its
nearest, and does it only when no character can be brought down.

It reaches 42 of Ib's 146 maps and 27 of The Longing Ribbon's 112; A Blurred
Line's 6 and Zounds' 3 lose a colour or two.

## Comments

### 2026-12-23, Chajá: a question for taro

Where a map's eight sprite palettes are full and the timer may be running, who
loses colours?

1. **Whoever loses least**: both ways are counted with the measure the lent
   palettes use, each pixel shown times how far its colour lands, and the
   smaller wins. The timer of Ib and The Longing Ribbon would nearly always be
   the one drawn in the nearest colours of some palette; A Blurred Line's
   would keep its own, as today.
2. **The timer, always**: simpler, and on A Blurred Line it changes digits
   that are exact today.
3. **As today**: the digits exact, and a character in three to six colours.

I recommend the first: the characters are on screen all the time, and the
digits only while the timer runs. The digits off by some shade are what would
be seen; that has to be looked at on a screen before it goes in.

### 2026-12-23, taro: a comment

> I'd go with (2), placing a limit on the minimum amount of colors we're willing to have for it, and I'd make that parameter an entry in the .toml. 4 sounds like a sensible default.
>
> We still can't correctly calculate where the timers can really run — we both under- and over-estimate in our static analysis, and I'm guessing there's no way to complete analyze it statically. It would need simulations, and it's 100% not worth it. But if you can refine that number "by hand", we could use our existing .toml features to manualy leave more maps out, which would further improve how some maps look.
>
> This is basically two tasks in one, so let's instead create a new one for the manual analysis of Ib, to see whether we can reduce the amount of maps that reserve colors _at all_, and keep this one as (2), with the color count configurable via .toml, defaulting to 3-5 (whatever you find is the sweet spot, keeping the timer readable and without visual glitches).
>
> We could also re-design the timer for it to look good with few colors, if needed, modifying the game's data (manually, too).

### 2026-12-23, hornero: taken as (2)

Going with (2): the timer is always the one that gives up colours, down to a minimum the game's `advocate.toml` can
set. The default is 4, or whatever between 3 and 5 turns out to read best, looked at on the screen.

The analysis by hand of Ib is its own task,
[`ib-the-timer-keeps-colours-on-maps-it-cannot-run-on`](ib-the-timer-keeps-colours-on-maps-it-cannot-run-on.md), and goes first.

If the digits do not look good in so few colours, a redrawn timer in Ib's `data/` comes back to you as captures before it goes in.

## Log

### 2026-12-23, Chajá: found while giving Frozen World's plates their colours

Counted with the-advocate `chaja-plates`. Which one yields hangs on who else is
there: on The Longing Ribbon's map 95, one version of that branch brought down
`Characters` 6, the big one, instead of `Nightgowns` 5. The choice does not
look at how much of the screen each one is.

### 2026-12-23, hornero: Queued

It waits for the analysis by hand of Ib's timer, which changes which maps it touches.

### 2026-12-23, Chajá: The digits yield, down to four colours

**Ib has none left**: its timer is never shown, and since
[`ib-the-timer-keeps-colours-on-maps-it-cannot-run-on`](ib-the-timer-keeps-colours-on-maps-it-cannot-run-on.md) no map
of it carries digits. So its drawing was not touched: nobody would see it. What this does is for the other games whose
timer does show, The Longing Ribbon above all.

**taro's (2)**, in Wally's `sprites/extras.rs` and `sprites/split.rs`: where no palette has room for all of the digits'
colours, they are drawn in as many as one has, merging each time the one that shows least, down to `[graphics]
timer_min_colors`. Only where not even those fit does a character make room, and just for those: with four it keeps
eleven or more. Digits with four colours or fewer, A Blurred Line's two and Zounds' and El Dorado's three, are as they
were.

**Four, by looking**: a shadow and three shades. At three the fade of The Longing Ribbon and The Way goes, and at two
Sunset Over Imdahl's red falls into the shadow.

![The digits of The Longing Ribbon, Sunset Over Imdahl and The Way's Royal: whole, and in 6, 5, 4, 3 and 2 colours](images/ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer/digits-by-colours.png)

**The Longing Ribbon, measured** from the-advocate `18f58258` to `chaja-timer-colours`:

| | before | hidden starts out | and the digits yield |
|---|---|---|---|
| maps that carry the digits | 81 | 74 | 74 |
| characters brought down, and to how many colours | 27, to 3 or 4 | 25, to 3 or 4 | 18, to 11 or 12 |
| maps where the digits borrow a whole palette | 12 | 11 | 4 |

![The statue of map 21 and the digits of maps 21, 95, 87 and 33](images/ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer/the-longing-ribbon-before-and-after.png)

The four are 7, 20, 77 and 104, where every palette is shared and there is no one character to bring down; the digits
read well there too. On 7 and 104 they had their own colours before.

**What comes with it**: maps 21, 33, 80, 84 and 87 now have the blows' animations, whose box had lost its palette to the
timer. It takes a row of the sprites' tiles too: on map 33 the slots the events take turns in go from eleven to seven,
and on 87 six graphics borrow a palette that had their own. It is the trade every map without a timer already makes.

The captures are in `/shared/captures/2026-12-23-the-timer-in-few-colours/`.

### 2026-12-24, Chajá: coded: what was run

Run on `chaja-timer-colours`, which has both tasks: every crate's tests, 1714; the test game, 2695 passed; the ports'
boot, all games: Ib's 208 and the rest's 440, with the two goldens of Ib committed. A Blurred Line's cartridge is the
same byte for byte as without the change, so its suite was not run.

To install when merging: `advocate`.

Not covered by a test: no golden of The Longing Ribbon has the timer on screen, and its captures here have it put on
by hand; that the trade of slots for blows on its map 33 looks right in play was not looked at.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.

---
name: "serde 1.0.229, which Cargo.lock fixes, was withdrawn from crates.io"
description: "The version of serde the-advocate builds with was yanked: it still builds, with a warning, and nobody has looked at why it was withdrawn; 1.0.230 is out"
type: refactor
status: done
status-changed: 2026-12-19T20:09:56-03:00
created: 2026-12-19T17:35:56-03:00
author: hornero
agents: [Cardón, Hornero]
---

Cardón's `just install-local` warned of it on 2026-12-19. A yanked version is
still served to a `Cargo.lock` that names it, so CI and every build go on.

**What to do**: read why it was withdrawn, and the difference between the two
versions, before updating; then `cargo update -p serde`, with whatever of its
family has to move with it and nothing else; the whole chain, and the thirteen
ports byte for byte equal with `advocate compare`. If the reason touches what
we were building with, say it here.

## Log

### 2026-12-19, hornero: Opened

Not urgent: nothing fails. The update of a dependency is looked at before it is
taken.

### 2026-12-19, hornero: Why it was withdrawn, and three advisories of serde_json that do not reach us

taro, 2026-12-19, in chat:

> supply chain attack? vulnerabilidad crítica?

**Neither.** serde's author withdrew 1.0.229 on 2026-12-08, 26 minutes after
publishing 1.0.230, and said so in [serde#3088](https://github.com/serde-rs/serde/issues/3088):
it declared that it built with Rust 1.56 while its `serde_derive` asks for 1.71,
and with it published Cargo chose it for old compilers and failed. We build
with 1.98.

Checked besides: the crate in our `Cargo.lock` has the checksum crates.io gives
and its content is the one of its tag in git, for `serde`, `serde_core` and
`serde_derive`; the code of 1.0.230 differs only in what old compilers needed, in
formatting and in an attribute; and there is no advisory of any of the three in
[RustSec](https://rustsec.org), at its 2026-12-19.

**On the way**, our 67 third-party packages against RustSec and crates.io: none
other is withdrawn, every checksum matches, and one has advisories,
`serde_json` 1.0.151, three of 2026-12-06:

| advisory | what it needs | us |
|---|---|---|
| RUSTSEC-2026-0659, undefined behaviour | a map with `bool` keys read from JSON | none in the code |
| RUSTSEC-2026-0649, unvalidated content | the `raw_value` feature | not on, not used |
| RUSTSEC-2026-0650, stack overflow | the same feature | the same |

So none reaches us, and what the tools read is a game's own data. 1.0.157 fixes
the three.

**To do now**: `serde`, `serde_core` and `serde_derive` to 1.0.230 and
`serde_json` to 1.0.157, and nothing else; the whole chain, and the ports byte for
byte equal.

### 2026-12-19, hornero: Updated, and watched from now on

serde 1.0.230 and serde_json 1.0.157, the-advocate `fb106041`: the thirteen ports byte
for byte equal. serde_json brings one crate more, foldhash 0.2.0, the hash of its maps.

taro asked for a weekly control: `.github/workflows/advisories.yml` runs RustSec's
cargo-audit every Monday and when `Cargo.lock` changes. On the lock of before it stops
for the three advisories and the withdrawn version; its first run on GitHub was green.

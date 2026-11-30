# 10: Thumbnails in Carbon

**Suggested model:** Sonnet

**What to build:** The Thumbnails style uses the same Carbon look and resolver as Titles: panel, tile layers, selection, icons, buttons, badge, search and font. Window thumbnails themselves are untouched, and the shadow under them is removed.

**Blocked by:** 09 (with a **go**)

**Status:** wontfix

- [ ] The hover buttons (only shown in Thumbnails) become Carbon ghost icon-only buttons, 24px (xs) square: `Close`, `Minimize`, `Maximize`, `Power`, from `@carbon/icons` as PDF template images like ticket 07's. Transparent at rest, `$background-hover` on hover, `$background-active` when pressed, no focus ring. They still close, minimize, go full screen and quit (moved here from ticket 07, gap #39).
- [ ] Thumbnails at Small, Medium and Large passes the checklist in both grays
- [ ] Light thumbnails sit cleanly on the dark tiles, with the selection still obvious
- [ ] Resolver tests extended to the Thumbnails style
- [ ] The switcher with 30+ windows opens no slower than before
- [ ] Builds, and tests pass. One commit.


## Comments

2026-11-30: The owner only ever uses the Titles style, so the Carbon work stops at Titles. Thumbnails and App Icons stay exactly as Upstream draws them. (Ticket 10's commit was reverted.)

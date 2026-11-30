# 11: App Icons in Carbon

**Suggested model:** Sonnet

**What to build:** The App Icons style uses the same Carbon look and resolver: panel, tile layers, selection, app-name labels, badge, search and font. App icons themselves are untouched, and the shadow under them is removed.

**Blocked by:** 09 (with a **go**), 10 (same files)

**Status:** wontfix

- [ ] App Icons at Small, Medium and Large passes the checklist in both grays
- [ ] No glass is left in any style
- [ ] Resolver tests extended to the App Icons style
- [ ] Builds, and tests pass. One commit.


## Comments

2026-11-30: The owner only ever uses the Titles style, so the Carbon work stops at Titles. Thumbnails and App Icons stay exactly as Upstream draws them. (Ticket 10's commit was reverted.)

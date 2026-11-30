# 09: Go/stop checkpoint

**Suggested model:** none. The owner decides.

**What to build:** Install a build from `carbon-ui` as the owner's AltTab. The owner uses the Carbon Titles switcher for a day, runs the Titles screenshot checklist (every size and state, both grays, search, a windowless app, Reduce Transparency and Increase Contrast, a scaled display), and says **go** or **stop**. On stop, reinstall the Personal build from `personal` using the Personal build runbook, and leave `carbon-ui` unmerged.

**Blocked by:** 05, 06, 07, 08

**Status:** done (go, 2026-11-30)

- [x] A `carbon-ui` build is installed, and the owner confirms it runs
- [ ] The owner has worked through the Titles checklist
- [x] Owner's decision recorded here: **go**. Tweaks made during the trial: gaps #40–#46 (SF Pro, icon spacing, dark icon column, no outline, 0.5px letter spacing, Blue 40 selection, border over the gaps)
- [ ] On stop: the Personal build is reinstalled and confirmed working
- [x] Owner decides the selected row's color after living with it (raised during the ticket 04 preview). All options use Carbon tokens:
  - A: keep the Selectable Tile look, `$layer-selected-01` fill + `$layer-selected-inverse` border
  - B: `$highlight` fill + `$border-interactive` (#4589ff) border. Search matches would then need bold instead of `$highlight`.
  - C: `$layer-selected-01` fill + `$border-interactive` border
  - **Decided early (gap #45): C with Blue 40 `$link-primary`.**


Not checked on screen before go (carry into the Thumbnails/App Icons checks): hover on other rows, typing to search, hidden/minimized/full-screen status icons, the Gray 90 picker.

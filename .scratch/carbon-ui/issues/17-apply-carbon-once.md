# 17: Apply the Carbon settings once per update

**Suggested model:** Sonnet

**What to build:** `CarbonSwitcher.applyToAppearance()` is hooked into both `Appearance.update()` and the size step that `update()` calls, so it runs twice in a row. Keep only the hook that covers every path (including screen and size changes without a full update), removing one line from an Upstream file. From review finding 4.

**Blocked by:** None (can start immediately)

**Status:** wontfix

- [x] Every path that sets Upstream's font, padding or shadow is still followed by exactly one `applyToAppearance()` call (check all callers of the size step)
- [ ] One hook line is removed from `Appearance.swift`
- [ ] Builds, and tests pass. One commit.

## Comments

Wontfix: the premise is wrong, so no code changed. The two hooks are not in sequence. `update()` calls the private `updateSize()` (which has no hook) then `updateTheme()`, then one `applyToAppearance()`: once per call, and it must come after `updateTheme()` because that sets `enablePanelShadow`. The other hook is in `applySize(_:)`, a separate entry that `update()` never calls. Its only caller is the Auto-size loop in `TilesView.resolveAutoSize`, which re-runs Upstream's size step (font, padding) per candidate size, so it needs its own override; it does not touch the theme or shadow. Callers of `update()`: `App.swift` (2), `TilesView.reset()`. No single placement covers both without moving Upstream code, e.g. reordering `updateTheme()` before `updateSize()`.

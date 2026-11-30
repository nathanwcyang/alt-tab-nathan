# 17: Apply the Carbon settings once per update

**Suggested model:** Sonnet

**What to build:** `CarbonSwitcher.applyToAppearance()` is hooked into both `Appearance.update()` and the size step that `update()` calls, so it runs twice in a row. Keep only the hook that covers every path (including screen and size changes without a full update), removing one line from an Upstream file. From review finding 4.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] Every path that sets Upstream's font, padding or shadow is still followed by exactly one `applyToAppearance()` call (check all callers of the size step)
- [ ] One hook line is removed from `Appearance.swift`
- [ ] Builds, and tests pass. One commit.

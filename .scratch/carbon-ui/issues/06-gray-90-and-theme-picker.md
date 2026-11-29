# 06: Gray 90 and the temporary theme picker

**Suggested model:** Sonnet

**What to build:** Add the Gray 90 token set to the Carbon look module, and a temporary stored "Carbon theme: Gray 100 / Gray 90" picker in Settings › Appearance. Flipping it changes the switcher the next time it opens, with no restart. This is the one deliberate change to the Settings window.

**Blocked by:** 04

**Status:** ready-for-agent

- [ ] Gray 90 values match the token table, with their citations
- [ ] Resolver tests cover Gray 90 for every case Gray 100 covers
- [ ] The picker flips the theme live, and the choice persists across relaunch
- [ ] Any Gray 90 layers that share a color are reported to the owner before this ticket is closed
- [ ] The picker is clearly marked temporary in code (to be removed in ticket 12)
- [ ] Builds, and tests pass. One commit.

# 12: Pick the winning gray and remove the picker

**Suggested model:** the owner picks, then Sonnet

**What to build:** The owner chooses Gray 100 or Gray 90. The winner is hard-coded, and the temporary picker, its stored preference key and any saved value are removed. Settings › Appearance goes back to Upstream's.

**Blocked by:** 09 (10 and 11 are wontfix: Titles only)

**Status:** done (Gray 100)

- [x] The owner's choice is recorded here: **Gray 100**
- [x] The switcher always uses the chosen gray. No picker, no preference key, no leftover stored value.
- [x] The losing gray's values are kept in the Carbon look module (unused, still tested), so switching later is one line
- [x] Builds, and tests pass. One commit.

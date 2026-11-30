# 08: Carbon search field and match highlight

**Suggested model:** Sonnet

**What to build:** Restyle the switcher's search field to Carbon's Search spec: `$field` background, `$border-strong` bottom border, `$text-placeholder`, `$icon-secondary`, and `$focus` while typing. Matched letters in results use `$highlight` if the token table confirmed it exists, otherwise bold `$text-primary`. The yellow highlight is removed.

**Blocked by:** 04

**Status:** ready-for-agent

- [ ] The search field matches the Carbon Search spec in both grays
- [ ] Matched letters stand out on resting, hovered and selected tiles
- [x] Search behaviour is unchanged (existing search tests pass)
- [x] Builds, and tests pass. One commit.

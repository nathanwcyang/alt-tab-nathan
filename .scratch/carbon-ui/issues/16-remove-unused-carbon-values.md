# 16: Remove Carbon values the switcher never reads

**Suggested model:** Sonnet

**What to build:** The Carbon look file is meant to hold every Carbon value the switcher uses, but some entries are never read: `heightXs`, `heightSm`, `heightLg`, `heightXl`, `height2xl` (only `heightMd` is used), `borderSubtle01`, and `layerSelectedInverse` (unused since the selected border became Blue 40). Remove them and their rows in the tests. The token table in `.scratch/carbon-ui/` stays as a reference. Keep the Gray 90 palette (owner decision, ticket 12). From review finding 3.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] Each listed entry is removed from the look file and from the tests' hex tables, after confirming by search that nothing reads it
- [ ] The citation ("no invented values") test still passes
- [ ] Nothing the switcher draws changes
- [ ] Builds, and tests pass. One commit.

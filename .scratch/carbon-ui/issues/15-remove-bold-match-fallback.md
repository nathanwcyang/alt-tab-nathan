# 15: Remove the unused bold search-match fallback

**Suggested model:** Sonnet

**What to build:** Search matches have a bold-text fallback that only applies if the selected row were filled with `$highlight` (option B at ticket 09). The owner chose option C, so `selectedRowUsesHighlight` is always false and the bold path can never run. Delete it: matches always use the `$highlight` background. From review finding 2.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] The `selectedRowUsesHighlight` flag, the bold branch in the resolver's search-match function, its `weight` field, the `searchBoldWeight` token, and the SemiBold mapping if nothing else uses it are gone
- [ ] Tests and specs no longer mention the fallback; the remaining search-match test still passes
- [ ] Search matches look exactly as before
- [ ] Builds, and tests pass. One commit.

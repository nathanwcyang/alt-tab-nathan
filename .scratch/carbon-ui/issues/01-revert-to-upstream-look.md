# 01: Revert the switcher's look to Upstream

**Suggested model:** Sonnet

**What to build:** Create the `carbon-ui` branch from the Personal branch, commit the Carbon switcher spec, then remove only the look half of the Patch: Clear glass for Titles, the Tint, the dark-mode sky selection highlight, and Geist Sans. After this ticket the switcher looks exactly as Upstream does on macOS 26 (Regular glass for Thumbnails and Titles, Clear glass for App Icons, system font). This commit is the safety checkpoint and the clean base for Syncs.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] `carbon-ui` exists, branched from `personal`, and the spec is committed on it
- [ ] Diffing the switcher appearance and panel background code against Upstream shows no look changes left. The Gate, the disabled updater and the skipped QA panel are untouched.
- [ ] Geist font files and their loading code are gone
- [ ] The glossary's Patch definition no longer lists the look changes, and the Clear glass, Tint and related terms are updated to match
- [ ] The panel background Specs.md scenarios describe Upstream's behaviour again
- [ ] The app builds, and existing tests pass
- [ ] A screenshot of Titles and Thumbnails on macOS 26 matches Upstream's look
- [ ] One commit, with a message that follows the repo's commit conventions
- [ ] `carbon-ui` is pushed to the Fork, after the owner approves the push

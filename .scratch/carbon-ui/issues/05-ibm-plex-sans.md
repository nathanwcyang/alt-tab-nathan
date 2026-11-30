# 05: IBM Plex Sans in the switcher

**Suggested model:** Sonnet

**What to build:** Bundle IBM Plex Sans, with its OFL license file, at the weights the type tokens and the bold search fallback need. Use it for all switcher text through the resolver. Scripts it doesn't cover fall back to the normal macOS font.

**Blocked by:** 04

**Status:** ready-for-agent

- [x] Switcher titles render in IBM Plex Sans at all three sizes
- [x] The license file ships alongside the font
- [ ] A window with a CJK or Arabic title shows readable fallback text, not empty boxes
- [x] Line heights and letter spacing match the token table
- [x] Builds, and tests pass. One commit.

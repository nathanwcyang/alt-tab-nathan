# 07: Carbon icons, hover buttons and badge on Titles

**Suggested model:** Opus (the icon pipeline is the riskiest part)

**What to build:** Turn the Carbon SVGs from the token table into vector PDF template images, following the repo's assets-optimization skill, tinted with Carbon icon tokens. Replace the hover traffic-light buttons with Carbon ghost icon-only buttons: `Close`, `Minimize`, `Maximize`, `Power`, with hover `$background-hover` and pressed `$background-active`, at Carbon's smallest button size. At Small, hide the buttons if they don't fit inside the tile. Replace the status icons with `ViewOff`, `Minimize` and `Maximize`, show the Space number as plain 12px text, and draw the Dock count as Carbon's badge indicator with number.

**Blocked by:** 04

**Status:** ready-for-agent

- [ ] Every icon used was confirmed in the MCP (via the token table)
- [ ] Icons are sharp on Retina and on a non-Retina or scaled display
- [ ] Buttons respond with Carbon hover and pressed states, and still close, minimize, full-screen and quit correctly
- [ ] At Small, the buttons fit inside the tile or are hidden. Never clipped.
- [ ] The status icons, the Space number and the badge show correctly on a hidden, minimized, full-screen and badged window
- [ ] Builds, and tests pass. One commit.

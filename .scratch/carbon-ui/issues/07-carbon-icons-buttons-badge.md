# 07: Carbon icons, hover buttons and badge on Titles

**Suggested model:** Opus (the icon pipeline is the riskiest part)

**What to build:** Turn the Carbon SVGs from the token table into vector PDF template images, following the repo's assets-optimization skill, tinted with Carbon icon tokens. Replace the hover traffic-light buttons with Carbon ghost icon-only buttons: `Close`, `Minimize`, `Maximize`, `Power`, with hover `$background-hover` and pressed `$background-active`, at Carbon's smallest button size. At Small, hide the buttons if they don't fit inside the tile. Replace the status icons with `ViewOff`, `Minimize` and `Maximize`, show the Space number as plain 12px text, and draw the Dock count as Carbon's badge indicator with number.

**Blocked by:** 04

**Status:** ready-for-agent

- [x] Every icon used was confirmed in the MCP (via the token table)
- [ ] Icons are sharp on Retina and on a non-Retina or scaled display
- [ ] Buttons respond with Carbon hover and pressed states, and still close, minimize, full-screen and quit correctly
- [ ] At Small, the buttons fit inside the tile or are hidden. Never clipped.
- [ ] The status icons, the Space number and the badge show correctly on a hidden, minimized, full-screen and badged window
- [x] Builds, and tests pass. One commit.

**Hover buttons not built:** Upstream shows the close / minimize / full-screen / quit buttons only in the
Thumbnails style (`TileOverView.showWindowControls` returns early for every other style), so Titles has no
hover buttons to restyle. Adding them to Titles would change how the switcher works, which the spec rules out.
The Carbon ghost buttons (`Close`, `Power` icons, `$background-hover` / `$background-active`, xs 24px) wait for
the Thumbnails ticket after the go/stop point, or for the owner to ask for buttons on Titles.


2026-11-30: The hover buttons were moved to ticket 10, which is now wontfix (Titles only). Titles never shows hover buttons, so they stay Upstream's.

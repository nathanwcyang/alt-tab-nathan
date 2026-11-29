# 02: Build the cited Carbon token table

**Suggested model:** Sonnet

**What to build:** A checked, cited table of every Carbon value the spec needs, pulled only from the Carbon MCP or the carbon-builder skill, never from memory. It's the single source the Carbon look module is built from. No Swift.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] For **both Gray 100 and Gray 90**, the table lists the sRGB hex value of each of these tokens: `$background`, `$layer-01`, `$layer-hover-01`, `$layer-selected-01`, `$border-subtle`, `$border-strong`, `$layer-selected-inverse`, `$text-primary`, `$text-secondary`, `$text-placeholder`, `$icon-primary`, `$icon-secondary`, `$field`, `$background-hover`, `$background-active`, `$focus`, `$highlight` (if it exists), and the badge indicator color token
- [ ] Spacing: `$spacing-05` (16px) and any other spacing step used
- [ ] Type: label-01, body-compact-01 and body-compact-02, each with its size, line height, weight and letter spacing
- [ ] The floating-menu shadow, the Selectable Tile spec (states, padding, minimum size, border width), the ghost icon-only button spec and sizes (including the smallest size), and the Search spec
- [ ] Icon names confirmed to exist: `Close`, `Minimize`, `Maximize`, `Power`, `ViewOff`, each with its SVG source
- [ ] Every row has its Carbon token name, value, and source link (docs URL or MCP result)
- [ ] Any value the MCP can't confirm is listed under "New gaps" for the owner, not guessed
- [ ] Flags any two Gray 90 layers that share a color
- [ ] Stored next to the spec, in the Carbon switcher scratch folder

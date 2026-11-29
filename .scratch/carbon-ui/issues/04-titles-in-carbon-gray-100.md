# 04: Titles in Carbon Gray 100

**Suggested model:** Opus

**What to build:** The Titles switcher drawn in Carbon Gray 100 from the resolver. That means a solid square panel with no glass, Carbon's floating-menu shadow instead of the system shadow, and a 1px `$border-subtle` outline. Tiles follow the Selectable Tile layers, 1px apart, with a filled and bordered selection. Titles use secondary and primary colors at 12/14/16px. The panel is forced dark, whatever the Theme preference or macOS appearance. The shadow under icons is removed. The drawing code only applies what the resolver returns, through small hooks in Upstream's files. The system font is fine for now.

**Blocked by:** 01, 03

**Status:** ready-for-agent

- [ ] Titles at Small, Medium and Large shows the Carbon panel, tiles and selection over a white window and over a busy photo
- [ ] The keyboard selection is obvious at a glance. Hovering another tile shows only the hover background.
- [ ] The switcher stays dark with the Theme preference set to Light, and with macOS in light mode
- [ ] Thumbnails and App Icons are unchanged from Upstream
- [ ] Changes to Upstream's files are only small hooks. The values all live in the Carbon look module.
- [ ] The panel background Specs.md manual scenarios are rewritten for the Carbon panel, for Titles
- [ ] The switcher with 30+ windows opens no slower than before
- [ ] Builds, and tests pass. One commit.

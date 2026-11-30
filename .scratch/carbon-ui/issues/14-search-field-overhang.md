# 14: Keep the Titles search field inside the panel

**Suggested model:** Sonnet

**What to build:** In the Titles style, the search bar that appears when you type sticks out 1px past the panel on the left, right and top. Titles uses a panel padding of -1 to hide the grid's outer gutters (gaps #36 and #43), but the search bar is still sized to the full grid width (2px wider than the panel) and placed from that -1. Make it exactly the panel's width and flush with the panel's top edge. Other styles are unchanged. From review finding 1.

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] In Titles, the search field's width equals the panel's width (`thumbnailsWidth + windowPadding * 2`), its x origin is 0, and its top edge is the panel's top edge
- [ ] Thumbnails and App Icons place the search field exactly as Upstream does
- [ ] The change is a small hook in Upstream's file, with the Carbon logic in the Carbon glue
- [ ] Builds, and tests pass. One commit.

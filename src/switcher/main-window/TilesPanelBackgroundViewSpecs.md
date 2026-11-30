# Switcher panel background — Specs

No unit tests: `NSGlassEffectView` needs macOS 26 at runtime, and CI runs on macOS 15. The Carbon values
themselves are unit-tested in `CarbonLookResolverTests.swift`.

## Summary

The switcher panel's background is one of four views, picked by `requiredEffectViewKind()`: the Carbon
panel for the Titles and Thumbnails styles (any macOS), frosted (macOS 25 and earlier), regular glass, or the private
clear-glass variant used by App Icons. `TilesView` caches one instance per kind and calls
`updateAppearance()` on reuse, so anything that varies with style or size has to be re-applied there rather
than at construction.

The Carbon panel (`CarbonSwitcher.swift`) is a solid `$background` with square corners and a 1px
`$border-subtle-00` outline. The window's own shadow is off; the panel draws Carbon's menu shadow
(`0 2px 6px rgba(0,0,0,.2)`) itself, inside a clear margin around the panel that `TilesView` adds to the
window. The panel is always dark, whatever AltTab's Theme preference or the macOS appearance. Its tiles
follow Carbon's Selectable Tile; see `CarbonLookResolverSpecs.md`.

## Manual scenarios

### Titles (Carbon Gray 100)

- **Solid panel over anything** — summon Titles at Small, Medium and Large over a pure white window and over
  a busy photo. The panel is solid `#161616` with nothing showing through, square corners, and a 1px
  `#393939` outline on all four sides. Tiles are `#262626`, 1px apart, with 16px padding around the icon and
  title.
- **Carbon shadow, not the system one** — around the panel there's only a soft, short shadow, slightly
  heavier below than above (2px down, 6px blur, 20% black). There's no large macOS window shadow and the
  shadow isn't clipped into a hard edge.
- **Selection and hover** — the keyboard selection is `#393939` with a 1px `#f4f4f4` border drawn inside
  the tile, and its title is `#f4f4f4`; other titles are `#c6c6c6`. Move the pointer over another tile: it
  turns `#333333` only, with no border, while the selection keeps its look. Hover the selected tile: it
  stays in the selected look. Cycle with Tab: the look follows instantly, with no fade. No focus ring
  appears anywhere.
- **Selected border inside** — with the selection beside other tiles, the 1px gutters stay visible on both
  sides of the selected border; the border never touches or doubles up with a neighbour.
- **Type** — titles use IBM Plex Sans (look at the "a" and "g" against the system font) at 12, 14 and 16pt for Small, Medium and Large, regular weight,
  vertically centred in the tile. Long titles still truncate where set in Settings.
- **Script fallback** — with windows titled in Chinese, Japanese, Korean and Arabic, the titles show readable text in
  macOS's fallback font, never empty boxes, and the row height does not change.
- **No shadow under icons** — app icons and the Dock badge have no shadow.
- **Status icons** — with a hidden app, a minimized window and a full-screen window, their rows end in
  Carbon's `ViewOff` (crossed eye), `Minimize` (arrows pointing in) and `Maximize` (arrows pointing out),
  16pt, `#c6c6c6`, vertically centred on the title. On the selected row they turn `#f4f4f4`, and back when the
  selection moves on. Two icons on one row sit 4pt apart and never touch the title. Hover each icon: the
  tooltip still names its status.
- **Space number** — with several Spaces, the Space slot shows a plain number ("2", "12") in IBM Plex Sans
  12pt, in the same color as the title, with no circle. A window on every Space still shows Upstream's star
  (Carbon has no icon for it).
- **Dock badge** — with an app whose Dock icon has a badge (Mail with unread mail), its app icon carries a
  red pill (`#fa4d56` in Gray 100, `#ff8389` in Gray 90) with white IBM Plex Sans 12pt digits, 16pt tall,
  4pt of padding each side, on the icon's top-right corner as before. One digit is a near-circle; four digits
  stay a pill. A badge longer than four characters is an 8pt dot.
- **Search field** — press the search shortcut in Titles. The field runs edge to edge just inside the outline,
  flush with the top and sides, 40pt tall, with no gap between it and the first row. It is `#262626` (Gray 90:
  `#393939`) with a 1px `#6f6f6f` (Gray 90: `#8d8d8d`) line along its bottom edge only, no rounded pill and no
  system bezel. The Carbon `Search` magnifier sits at the left in `#c6c6c6`, the placeholder "Search" is
  `#f4f4f4` at 40% in IBM Plex Sans at the row's size, and typed text is `#f4f4f4`, vertically centred. While the
  caret is in the field a 2px white (`#ffffff`) border shows on all four sides; it goes when search ends. The
  clear button still appears once text is typed. Typing, arrows, Esc and the search shortcut behave as before.
- **Search matches** — type part of a title: the matched letters sit on a `#001d6c` (Gray 90: `#002d9c`) navy
  chip with the title color unchanged and no yellow anywhere, on a resting row, a hovered row and the selected
  row (`#393939`), and when an app name matches the halo behind its icon is navy too. Letters stay readable.
- **Back to Upstream (search)** — in App Icons the search field is the system pill and matches
  are yellow with dark text, as before.
- **Icon sharpness** — on Retina and on a non-Retina or scaled display, the status icons have clean edges
  with no blur or jaggies at every size.
- **No hover buttons** — the Titles style still shows no close / minimize / full-screen / quit buttons on
  hover, as in Upstream (they only exist on Thumbnails).
- **Back to Upstream** — switch a shortcut to App Icons: the badge is Upstream's, with nothing left over from
  Titles.
- **Always dark** — set AltTab's Theme preference to Light, then set macOS to light mode: the panel, its
  scrollers and the search field all stay dark.
- **Auto size** — with the size set to Auto, the switcher picks Small, Medium or Large to fit, and the
  Carbon type and padding match the size it picked.
- **Reduce Transparency and Increase Contrast** — turn each on and summon Titles: the panel looks the same.
- **Non-Retina or scaled display** — the outline, gutters and selected border are crisp single lines.
- **Mixed shortcuts** — give one shortcut Titles, one Thumbnails and one App Icons. Alternate between them:
  Titles and Thumbnails are Carbon every time and App Icons is Upstream's every time (glass, accent highlight,
  rounded tiles, icon shadows), with nothing left over from the other styles.

### Carbon theme picker (temporary, removed in ticket 12)

- **Flip without restart** — in Settings > Appearance, the "Carbon theme" row sits under Theme. Summon Titles, dismiss,
  pick Gray 90, summon again: panel `#262626` with a `#525252` outline, tiles `#393939`, hover `#474747`,
  selection `#525252` with a `#f4f4f4` border. Pick Gray 100 and summon again: back to the Gray 100 colors above.
  No restart in between.
- **Persists across relaunch** — pick Gray 90, quit and relaunch AltTab: the picker still reads Gray 90 and Titles
  opens in Gray 90.
- **Only Carbon styles** — the picker flips Titles and Thumbnails; with App Icons it changes nothing.

### Thumbnails (Carbon Gray 100)

Everything under Titles above holds for Thumbnails too (panel, shadow, tile colors, selection and hover, type,
status icons, Space number, badge, search field and matches, always dark, Auto size, accessibility settings,
crisp 1px lines). What differs:

- **Grid to the edge** — summon Thumbnails at Small, Medium and Large with enough windows for several rows. The
  widest row touches the panel's left and right edges and the first and last rows touch its top and bottom, with
  no outline; between tiles, across and down, there is only a 1px `#161616` line. A shorter row sits centred,
  with panel `#161616` on either side of it.
- **Selected border in the grid** — select a tile in the middle of the grid: its 1px `#78a9ff` border covers the
  1px lines on all four sides, so no dark line runs between it and any neighbour. Select a tile on each edge and
  corner: the border never draws outside the panel, and on a side with no neighbour (the panel edge, or beside a
  short centred row) it sits on the tile's own edge.
- **Header icon block** — each tile has a `#161616` (Gray 90: `#262626`) block behind its app icon, flush with the
  tile's top-left corner, as tall as the icon row plus 16pt above and below and 16pt wider than the icon on each
  side; the title starts 16pt after the block. It does not run down beside the window's picture. On the selected
  tile the blue border runs over the block.
- **Window pictures untouched** — thumbnails show exactly as before, with no shadow under them, on Small, Medium
  and Large. Over a white window, the picture sits inside the tile's 16pt of `#262626` padding; check that it
  still reads as separate from the tile and that the selection is still obvious.
- **Hover buttons** — hover a tile: close, minimize, full screen and quit show as Carbon `Close`, `Minimize`,
  `Maximize` and `Power` icons, 16pt in `#f4f4f4`, each in a 24pt square, at the thumbnail's top-left as before,
  with no colored circles. At rest the square is transparent; under the pointer it is `rgba(141,141,141,0.16)`;
  while the mouse button is held on it, `rgba(141,141,141,0.4)`. No focus ring. Each still closes, minimizes,
  toggles full screen or quits, and a button the window can't use is hidden as before. Check the icons over a
  white window's picture and a dark one.
- **Hover buttons off** — turn on "Hide colored circles on mouse hover" in Settings: no hover buttons appear.
- **Opening speed** — with 30+ windows open, Thumbnails opens no slower than before.

### App Icons (Upstream)

- **Glass corners clip to the glass shape** — the backing layer clips to the same continuous corner
  radius as `NSGlassEffectView`, which bounds the rectangular corner artifacts of
  [#5757](https://github.com/lwouis/alt-tab-macos/issues/5757). Change App Icons sizes (50pt, 55pt, 75pt corners). Inspect all four
  corners in light and dark appearances, including against contrasting backgrounds. Selection, scrolling
  and search stay usable.
- **Recheck on later macOS builds** — this works around a rendering bug rather than identifying it.
  Disabling the window shadow, allowing glass layout, and clipping to a rectangle all failed to fix it.
  Confirm the artifact is still there before keeping the rounded clip.

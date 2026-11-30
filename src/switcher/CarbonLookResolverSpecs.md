# Carbon look and resolver — Specs

## Summary

`CarbonLook` holds every Carbon value the switcher uses, for both dark themes (Gray 100 and Gray 90). Each
value is a `CarbonToken`: the value, its Carbon token name, and the source it was copied from (an IBM npm
package and file, a carbondesignsystem.com URL, or a numbered gap decision in `.scratch/carbon-ui/spec.md`).
The only allowed origin of a value is `.scratch/carbon-ui/token-table.md`.

`CarbonLookResolver` turns (Carbon theme, switcher style, switcher size, tile state) into the values the
views draw. It is pure Foundation, so it runs in the `unit-tests` target on CI. `CarbonSwitcher.swift` applies
it to the styles in `CarbonLookResolver.styles` (Titles and Thumbnails); App Icons doesn't read it yet.

## Behavior & edge cases

- **Tile background:** resting `$layer-01`, hovered `$layer-hover-01`, selected `$layer-selected-01` (gap #28).
- **Tile border:** only a selected tile has one: 1px `$link-primary` (Carbon Blue 40, gap #45). Resting and hovered tiles
  return no border and width 0.
- **Selected border frame (gap #46):** `selectionBorderFrame` grows the tile by one gutter on each side (left, right, top,
  bottom) where another tile lies across that gutter, so the border replaces the dark line between them. A side with no
  neighbour (the grid's outer edge, or beside a short centred row) stays on the tile. The result never leaves the
  document. In Titles this is just above and below; in the Thumbnails grid it is all four sides.
- **Icon block height (gaps #42, #47):** the full tile height in Titles; in Thumbnails only the header row plus the
  tile's `$spacing-05` above and below it.
- **Carbon styles:** `styles` is Titles and Thumbnails. App Icons is not Carbon until ticket 11.
- **Hover buttons (Thumbnails only):** Carbon's ghost icon-only button at xs: 24 square, a 16px `$icon-primary` icon,
  transparent at rest, `$background-hover` when hovered, `$background-active` when pressed (pressed wins), and never a
  `$focus` ring. Icons: `Close` (only on Carbon's 32px artboard, drawn at 16), `Minimize`, `Maximize`, `Power`.
- **Selection wins:** `state(isSelected:isHovered:)` returns `.selected` whenever the tile is selected, so a
  tile is never drawn both hovered and selected (gap #29).
- **`$focus` is never produced.** The keyboard selection is shown by the selected style alone (gap #29).
- **Title color:** `$text-secondary`, or `$text-primary` when selected. Carbon's tile uses `$text-primary` in
  every state; the secondary color at rest is a deliberate deviation.
- **Type:** Small → `$label-01` (12), Medium → `$body-compact-01` (14), Large → `$body-compact-02` (16), each
  with Carbon's weight, line height (a multiple of the size) and letter spacing (gap #21).
- **Status icons:** `$icon-secondary`, or `$icon-primary` when selected (Carbon's secondary-to-primary rule).
  Each status slot is a 16px icon plus a `$spacing-02` (4) gap: 20 × 16.
- **Icons:** `ViewOff`, `Minimize`, `Maximize`, `Search` and `Power` from `@carbon/icons@11.92.0` `svg/16/`, and `Close`
  from `svg/32/`, each the name of a bundled template PDF (`resources/icons/carbon/`), tinted at draw time.
- **Badge:** Carbon's badge indicator: `$support-error` fill, `$text-on-color` text in `$helper-text-01`
  (12px, the badge's own type style), `$spacing-02` inline padding, `$spacing-01` bottom padding, min size
  `$spacing-03` (8), max height `$spacing-05` (16). With text it is 16 tall and text width + 8 wide (rounded
  up), at least 8; without text it is Carbon's 8 × 8 dot.
- **Search field:** `$field-01` background, a 1px `$border-strong-01` bottom border, `$text-primary` text,
  `$text-placeholder` placeholder, `$icon-secondary` magnifier, and a 2px `$focus` border while the field has the
  caret (`focus-outline('outline')`). Height is `md`, 40: Carbon's default Search size, and the nearest to
  AltTab's own bar (28 on macOS 13-15, 36 on 26). Type is the same Carbon style as the rows. No padding around the
  field: Carbon gives none for a search field in a panel, so it sits flush like the rows (gap #36).
- **Search match:** matched letters get a `$highlight` background and keep the title color (gap #25). If the
  selected row ever becomes a `$highlight` fill (`selectedRowUsesHighlight`), only that row's matches turn
  SemiBold (600) in `$text-primary` instead, because a `$highlight` chip would vanish on it.
- **Padding:** `$spacing-05` (16) on every tile, every style and size (gap #27).
- **Style:** an input, but every Carbon style resolves the same tile today.
- **Size:** `CarbonSize` has only small, medium and large. `size(_:)` maps AltTab's size after `Auto` is
  resolved; a leftover `.auto` maps to `.large`, as Upstream draws it.
- **Line height in points:** size × Carbon's multiple, rounded to a whole point (16, 18, 22). Rounding, not
  rounding up: 14 × 1.28572 is 18.00008.
- **Always dark:** neither the macOS appearance nor AltTab's Theme preference is an input.
- **Panel:** `$background`, no outline (gap #43 reverses gap #18), square corners (gap #16), and
  Carbon's menu shadow `0 2px 6px 0 rgba(0,0,0,.2)` (gap #17).
- **Colors** are sRGB components (0...1) with alpha, because Carbon's hex values are sRGB.

## Test scenarios

Mirrors `CarbonLookResolverTests.swift` 1:1.

- **testPaletteMatchesTokenTable** — every color in both palettes equals the hex/rgba copied from the token table, and no palette entry is missing from that copy.
- **testEveryValueHasTokenNameAndSource** — every field of both palettes, the metrics and the icons is a `CarbonToken` with a non-empty token name and source (the "nothing invented" check).
- **testLayersNeverShareAColor** — `$background`, `$layer-01`, `$layer-hover-01` and `$layer-selected-01` are four different colors in each theme.
- **testEveryStyleSizeAndState** — theme × style × size × state returns the expected background, border, border width, title color, status icon color, font size and padding.
- **testSelectedWinsOverHovered** — hovered and selected resolves as selected, and looks identical to selected.
- **testTypeMapping** — Small, Medium and Large map to label-01, body-compact-01 and body-compact-02 with their full type values.
- **testSizeMapping** — Small, Medium and Large map to themselves; Auto maps to Large.
- **testLineHeightInPoints** — Small, Medium and Large give 16, 18 and 22 points.
- **testPanel** — each theme's panel background, outline, outline width, corners and shadow.
- **testIconsAreTheTableNamesAndBundledTemplates** — the icons are `ViewOff`, `Minimize`, `Maximize`, `Search`, `Close` and `Power` from `@carbon/icons@11.92.0` (`Close` from `svg/32/`, the rest from `svg/16/`), each a `…Template` resource.
- **testCarbonStyles** — Titles and Thumbnails are Carbon; App Icons is not.
- **testThumbnailsTiles** — every Thumbnails theme × size × state resolves exactly like Titles, and AltTab's sizes map to 12, 14 and 16.
- **testIconButton** — the hover button is 24 square with a 16 `$icon-primary` icon; transparent at rest, `$background-hover` hovered, `$background-active` pressed, and pressed wins over hovered.
- **testIconBlockHeight** — Titles gets the full tile height; Thumbnails gets the header row plus 16 above and below.
- **testSelectionBorderFrame** — in a 2 × 2 grid the border grows only towards neighbours; a lone tile stays put; a short centred last row grows up only; the result never leaves the document; a Titles row grows above and below.
- **testStatusIconCell** — a status slot is 20 × 16.
- **testBadge** — each theme's badge fill, text color and type.
- **testBadgeSize** — no text gives the 8 × 8 dot; one digit gives 16 × 16; four digits round the width up.
- **testSearchField** — each theme and size gives the field's background, borders and widths, text, placeholder, icon, type, height 40 and padding 0.
- **testSearchMatch** — matches are `$highlight` with no foreground or weight change; with `selectedRowUsesHighlight` only the selected row turns SemiBold `$text-primary`.

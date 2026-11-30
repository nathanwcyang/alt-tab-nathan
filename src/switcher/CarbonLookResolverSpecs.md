# Carbon look and resolver — Specs

## Summary

`CarbonLook` holds every Carbon value the switcher uses, for both dark themes (Gray 100 and Gray 90). Each
value is a `CarbonToken`: the value, its Carbon token name, and the source it was copied from (an IBM npm
package and file, a carbondesignsystem.com URL, or a numbered gap decision in `.scratch/carbon-ui/spec.md`).
The only allowed origin of a value is `.scratch/carbon-ui/token-table.md`.

`CarbonLookResolver` turns (Carbon theme, switcher style, switcher size, tile state) into the values the
views draw. It is pure Foundation, so it runs in the `unit-tests` target on CI. `CarbonSwitcher.swift` applies
it to the Titles style; the other styles don't read it yet.

## Behavior & edge cases

- **Tile background:** resting `$layer-01`, hovered `$layer-hover-01`, selected `$layer-selected-01` (gap #28).
- **Tile border:** only a selected tile has one: 1px `$layer-selected-inverse`, drawn inside the tile so it
  never touches a neighbour. Resting and hovered tiles return no border and width 0.
- **Selection wins:** `state(isSelected:isHovered:)` returns `.selected` whenever the tile is selected, so a
  tile is never drawn both hovered and selected (gap #29).
- **`$focus` is never produced.** The keyboard selection is shown by the selected style alone (gap #29).
- **Title color:** `$text-secondary`, or `$text-primary` when selected. Carbon's tile uses `$text-primary` in
  every state; the secondary color at rest is a deliberate deviation.
- **Type:** Small → `$label-01` (12), Medium → `$body-compact-01` (14), Large → `$body-compact-02` (16), each
  with Carbon's weight, line height (a multiple of the size) and letter spacing (gap #21).
- **Padding:** `$spacing-05` (16) on every tile, every style and size (gap #27).
- **Style:** an input, but every style resolves the same today.
- **Size:** `CarbonSize` has only small, medium and large. `size(_:)` maps AltTab's size after `Auto` is
  resolved; a leftover `.auto` maps to `.large`, as Upstream draws it.
- **Line height in points:** size × Carbon's multiple, rounded to a whole point (16, 18, 22). Rounding, not
  rounding up: 14 × 1.28572 is 18.00008.
- **Always dark:** neither the macOS appearance nor AltTab's Theme preference is an input.
- **Panel:** `$background`, a 1px `$border-subtle-00` outline (gap #18), square corners (gap #16), and
  Carbon's menu shadow `0 2px 6px 0 rgba(0,0,0,.2)` (gap #17).
- **Colors** are sRGB components (0...1) with alpha, because Carbon's hex values are sRGB.

## Test scenarios

Mirrors `CarbonLookResolverTests.swift` 1:1.

- **testPaletteMatchesTokenTable** — every color in both palettes equals the hex/rgba copied from the token table, and no palette entry is missing from that copy.
- **testEveryValueHasTokenNameAndSource** — every field of both palettes and of the metrics is a `CarbonToken` with a non-empty token name and source (the "nothing invented" check).
- **testLayersNeverShareAColor** — `$background`, `$layer-01`, `$layer-hover-01` and `$layer-selected-01` are four different colors in each theme.
- **testEveryStyleSizeAndState** — theme × style × size × state returns the expected background, border, border width, title color, font size and padding.
- **testSelectedWinsOverHovered** — hovered and selected resolves as selected, and looks identical to selected.
- **testTypeMapping** — Small, Medium and Large map to label-01, body-compact-01 and body-compact-02 with their full type values.
- **testSizeMapping** — Small, Medium and Large map to themselves; Auto maps to Large.
- **testLineHeightInPoints** — Small, Medium and Large give 16, 18 and 22 points.
- **testPanel** — each theme's panel background, outline, outline width, corners and shadow.

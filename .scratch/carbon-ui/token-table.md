# Carbon token table (ticket 02)

Sources: Carbon MCP only (`docs_search`, `code_search`), queried 2026-11-29. Docs index last crawled 2026-09-30; icons index is `@carbon/icons-react` repo ref v11.120.0.
Rule applied: nothing here is from memory. A cell reads **NOT CONFIRMED** where the MCP returned no value; those items are listed under "New gaps".

Headline: the MCP docs index is prose-only. It names tokens and which token each element uses, but it returned **hex values for only 2 tokens** (`$background` in Gray 90 and Gray 100). Every other hex is a gap.

URL prefix used below: `C = https://carbondesignsystem.com/building-blocks`

## Color: Gray 100

| Carbon token | value (sRGB hex) | source |
|---|---|---|
| `$background` | `#161616` | `C/foundations/color/overview/#gray-90` (chunk "Gray 100 Global background dark $background #161616") |
| `$layer-01` | NOT CONFIRMED. Docs only say it is "Gray 90" (palette step, no hex) | `C/foundations/color/overview/#dark-themes` |
| `$layer-hover-01` | NOT CONFIRMED | none |
| `$layer-selected-01` | NOT CONFIRMED. Rule only: selected is "one full step lighter" than enabled | `C/foundations/color/overview/#selected` |
| `$border-subtle` | NOT CONFIRMED | none |
| `$border-strong` | NOT CONFIRMED | none |
| `$border-inverse` | NOT CONFIRMED | none |
| `$text-primary` | NOT CONFIRMED | none |
| `$text-secondary` | NOT CONFIRMED | none |
| `$text-placeholder` | NOT CONFIRMED | none |
| `$icon-primary` | NOT CONFIRMED | none |
| `$icon-secondary` | NOT CONFIRMED | none |
| `$field` (`$field-01`) | NOT CONFIRMED | none |
| `$background-hover` | NOT CONFIRMED | none |
| `$background-active` | NOT CONFIRMED | none |
| `$focus` | NOT CONFIRMED. Docs say only "In the dark themes, the focus state usually appears as a White border" (not a token value) | `C/foundations/color/overview/#selected` |
| `$highlight` | NOT FOUND in any query (see Notes) | MCP docs_search: "highlight token search match text highlight color" |
| badge indicator color token | NOT CONFIRMED (token name not given either) | MCP docs_search: "badge indicator", "badge with number color" |

Confirmed palette-step logic for Gray 100 (names only, no hex): global background Gray 100; first layer Gray 90; second layer Gray 80; third Gray 70. Source: `C/foundations/color/overview/#dark-themes`.

## Color: Gray 90

| Carbon token | value (sRGB hex) | source |
|---|---|---|
| `$background` | `#262626` | `C/foundations/color/overview/#gray-90` |
| `$layer-01` | NOT CONFIRMED. Docs say first layer uses "Gray 80" (palette step, no hex) | `C/foundations/color/overview/#dark-themes` |
| `$layer-hover-01` | NOT CONFIRMED | none |
| `$layer-selected-01` | NOT CONFIRMED. Rule only: one full step lighter than enabled | `C/foundations/color/overview/#selected` |
| `$border-subtle` | NOT CONFIRMED | none |
| `$border-strong` | NOT CONFIRMED | none |
| `$border-inverse` | NOT CONFIRMED | none |
| `$text-primary` | NOT CONFIRMED | none |
| `$text-secondary` | NOT CONFIRMED | none |
| `$text-placeholder` | NOT CONFIRMED | none |
| `$icon-primary` | NOT CONFIRMED | none |
| `$icon-secondary` | NOT CONFIRMED | none |
| `$field` (`$field-01`) | NOT CONFIRMED | none |
| `$background-hover` | NOT CONFIRMED | none |
| `$background-active` | NOT CONFIRMED | none |
| `$focus` | NOT CONFIRMED | none |
| `$highlight` | NOT FOUND (same as Gray 100) | MCP docs_search |
| badge indicator color token | NOT CONFIRMED | MCP docs_search |

Confirmed palette-step logic for Gray 90 (names only): global background Gray 90; first layer Gray 80; second layer Gray 70; third Gray 60. Source: `C/foundations/color/overview/#dark-themes`.

Token-name facts confirmed (names only): layer sets use `-01/-02/-03` suffixes (`C/foundations/color/guidelines/#gray-100`); `$background-hover` and `$background-active` exist as ghost-button tokens (`C/core/components/button/specifications/#ghost-icon-only-button-interactive-state-color`); `$border-inverse`, `$border-disabled`, `$focus`, `$text-disabled`, `$icon-disabled` exist (tile spec below); `$text-placeholder`, `$icon-secondary`, `$border-strong`, `$field` exist (search spec below); `$border-subtle` exists (dropdown/search specs); `$focus-inset` exists (button spec).

## Spacing

| Carbon token | value | source |
|---|---|---|
| `$spacing-01` | 0.125rem / 2px | `C/foundations/spacing/overview/#spacing-scale` |
| `$spacing-02` | 0.25rem / 4px | same |
| `$spacing-03` | 0.5rem / 8px | same |
| `$spacing-04` | 0.75rem / 12px | same |
| `$spacing-05` | 1rem / 16px | same |
| `$spacing-06` | 1.5rem / 24px | same |
| `$spacing-07` | 2rem / 32px | same |
| `$spacing-08` | 2.5rem / 40px | same |
| `$spacing-09` | 3rem / 48px | same |
| `$spacing-10` | 4rem / 64px | same |
| `$spacing-11` | 5rem / 80px | same |
| `$spacing-12` | 6rem / 96px | same |
| `$spacing-13` | 10rem / 160px | same |
| 1px tile gutter (spec gap #20) | NOT CONFIRMED. No Carbon spacing token is 1px; "condensed gutter" value not returned (see Notes) | MCP docs_search: spacing queries |

## Type

| Carbon token | size | line height | weight | letter spacing | source |
|---|---|---|---|---|---|
| `$label-01` | NOT CONFIRMED | NOT CONFIRMED | NOT CONFIRMED | NOT CONFIRMED | none. Only `$label-02` (14px/Regular 400) seen at `C/core/components/ai-label/specifications/#explainability-popover-type` |
| `$body-compact-01` | 14px / 0.875rem | NOT CONFIRMED | Regular / 400 | NOT CONFIRMED | `C/core/components/tile/specifications/#typography`; `C/core/components/link/specifications/#typography` |
| `$body-compact-02` | 16px / 1rem | NOT CONFIRMED | Regular / 400 | NOT CONFIRMED | `C/core/components/link/specifications/#typography` |
| `$helper-text-01` (12px, for reference only) | 12px / 0.75rem | NOT CONFIRMED | Regular / 400 | NOT CONFIRMED | `C/core/components/link/specifications/#typography` |

Other confirmed type facts: productive set base size 14px (`C/foundations/typography/type-sets/#base-type-sizes`); productive styles use suffix `-01` (`.../type-sets/#body-styles`); typeface is IBM Plex (`C/foundations/typography/overview/`). Tile title default token is `$body-compact-01` (can be customised).

## Shadow

| Carbon element | value | source |
|---|---|---|
| Menu container `box-shadow` | `0 2px 6px 0 rgba(0,0,0,.2)` | `C/core/components/menu/specifications/#color` |
| Dropdown menu `box-shadow` | `0 2px 6px 0 rgba(0,0,0,.2)` | `C/core/components/dropdown/specifications/#color` |
| Carbon token name for this shadow | NOT CONFIRMED (docs list a raw value, no `$shadow` token) | same pages |

Matches the spec's `0 2px 6px rgba(0,0,0,0.2)` (spec omits the `0` spread, same value).

## Selectable Tile spec

| Carbon token / property | value | source |
|---|---|---|
| Container background (rest) | `$layer` (contextual; set form `$layer-01`) | `C/core/components/tile/specifications/#selectable-tile-color` |
| Text color (rest) | `$text-primary` | same |
| Border (rest) | `$border-tile` (contextual); hex NOT CONFIRMED | same |
| Icon (checkmark) | `$icon-primary` | same |
| State: hover | background `$layer-hover` | `C/core/components/tile/specifications/#selectable-tile-interactive-state-color` |
| State: hover + selected | background `$layer-hover`, border `$border-inverse` | same |
| State: selected | border `$border-inverse` (no background token listed) | same |
| State: focus | border `$focus` | same |
| State: disabled | border `$border-disabled`, text `$text-disabled`, icon `$icon-disabled` | same |
| min-height | 64px / 4rem | `C/core/components/tile/specifications/#selectable-tile-structure` |
| min-width | 128px / 8rem | same |
| Content padding (top/bottom/left/right) | 16px / 1rem = `$spacing-05` | same |
| Icon padding (all sides) / icon size | 16px = `$spacing-05` / 16px | same |
| Border width | NOT CONFIRMED | none |
| Title type | `$body-compact-01`, 14px, Regular 400 | `C/core/components/tile/specifications/#typography` |

## Ghost icon-only button spec + sizes

| Carbon token / property | value | source |
|---|---|---|
| Icon fill | `$icon-primary` | `C/core/components/button/specifications/#ghost-icon-only-button-color` |
| Container background (rest) | transparent | same |
| Hover | background `$background-hover` | `C/core/components/button/specifications/#ghost-icon-only-button-interactive-state-color` |
| Focus | border `$focus` | same |
| Active (pressed) | background `$background-active` | same |
| Disabled | icon `$icon-disabled` | same |
| Structure | ghost icon only button padding-left/right 16px = `$spacing-05` | `C/core/components/button/specifications/#ghost-button-structure` |
| Size names | extra small, small, medium, large (productive), large (expressive), extra large, 2XL | `C/core/components/button/guidelines/#button-sizes` |
| Smallest size | extra small (name confirmed) | same |
| Pixel height of extra small / small / medium | NOT CONFIRMED for Button. Guidelines say small pairs with 32px inputs and medium with 40px inputs, which is not a button-height statement | same; numeric heights live in the spec "Size" section, which the MCP did not return |
| Icon-only button width (square?) | NOT CONFIRMED | none |

## Search spec

| Carbon token / property | value | source |
|---|---|---|
| Field background | `$field` (contextual) | `C/core/components/search/specifications/#color` |
| Border-bottom | `$border-strong` (contextual) | same |
| Placeholder text | `$text-placeholder` | same |
| Search icon fill | `$icon-secondary` (contextual) | same |
| Focus | field border `$focus` | `C/core/components/search/specifications/#interactive-colors` |
| Filled | field text `$text-primary`, close icon `$icon-primary` | same |
| Disabled | text `$text-disabled`, search icon `$icon-disabled` | same |
| Heights | xs 24px, sm 32px, md 40px (default), lg 48px | `C/core/components/search/guidelines/#default-input-heights` |
| Field text type token / size | NOT CONFIRMED | none |
| Border-bottom width | NOT CONFIRMED for Search (Select spec says 1px, not Search) | none |

## Badge indicator

| Carbon item | value | source |
|---|---|---|
| Badge indicator (with number) exists | Yes: "Useful when a count of new or updated items is available" | `C/core/patterns/status-indicators/#badge-indicator` |
| Anatomy | "A. Shape with or without number (color)  B. Icon (outline)" | `C/core/patterns/status-indicators/#3-badge-indicator` |
| Badge color token / hex | NOT CONFIRMED | MCP docs_search: "badge indicator", "badge with number color", "notification badge color support-error red badge number" |
| Badge number type token / size | NOT CONFIRMED | none |

## Icons

All five icon names were checked with `code_search`, `filters {"asset_type":"icon"}`, no `component_type`, query = shortest name. Import line for each: `import { <Name> } from "@carbon/icons-react";`.

| Spec name | MCP result | `import` export name | SVG source (from MCP `sizes[].code`) | source |
|---|---|---|---|---|
| `Close` | EXISTS (`name: close`). Only the **32px** SVG was returned (`available_sizes: [32]`) though `usage` lists 16/20/24/32 | `Close` | viewBox `0 0 32 32`; `<polygon points="17.4141 16 24 9.4141 22.5859 8 16 14.5859 9.4143 8 8 9.4141 14.5859 16 8 22.5859 9.4143 24 16 17.4141 22.5859 24 24 22.5859 17.4141 16"/>` | MCP code_search: "Close" (https://github.com/carbon-design-system/carbon/blob/v11.120.0/packages/icons/src/svg/32/close.svg) |
| `Subtract` | **NOT FOUND** (queries "Subtract", "subtract", "subtract--alt" returned only unrelated icons) | n/a | n/a | MCP code_search x3 |
| `Maximize` | EXISTS (`name: maximize`), 16px | `Maximize` | viewBox `0 0 16 16`; `<polygon points="6,15 6,14 2.7,14 7,9.7 6.3,9 2,13.3 2,10 1,10 1,15"/>` + `<polygon points="10,1 10,2 13.3,2 9,6.3 9.7,7 14,2.7 14,6 15,6 15,1"/>` | MCP code_search: "Maximize" (.../svg/16/maximize.svg) |
| `Power` | EXISTS (`name: power`), 16px | `Power` | viewBox `0 0 16 16`; `<path d="M11.2,2.9l-0.5,0.9c2.6,1.5,3.5,4.9,2,7.5s-4.9,3.5-7.5,2s-3.5-4.9-2-7.5c0.5-0.8,1.2-1.5,2-2L4.8,2.9 c-3.1,1.8-4.2,5.8-2.4,8.9s5.8,4.2,8.9,2.4s4.2-5.8,2.4-8.9C13.1,4.3,12.2,3.4,11.2,2.9z"/>` + `<rect x="7.5" y="1" width="1" height="7"/>` | MCP code_search: "Power" (.../svg/16/power.svg) |
| `ViewOff` | EXISTS (`name: view--off`), 16px. Query "ViewOff" failed; "view off" and "view--off" found it | `ViewOff` | viewBox `0 0 16 16`; three paths: `M2.6,11.3l0.7-0.7C2.6,9.8,1.9,9,1.5,8c1-2.5,3.8-4.5,6.5-4.5c0.7,0,1.4,0.1,2,0.4l0.8-0.8C9.9,2.7,9,2.5,8,2.5 C4.7,2.6,1.7,4.7,0.5,7.8c0,0.1,0,0.2,0,0.3C1,9.3,1.7,10.4,2.6,11.3z` ; `M6,7.9c0.1-1,0.9-1.8,1.8-1.8l0.9-0.9C7.2,4.7,5.5,5.6,5.1,7.2C5,7.7,5,8.3,5.1,8.8L6,7.9z` ; `M15.5,7.8c-0.6-1.5-1.6-2.8-2.9-3.7L15,1.7L14.3,1L1,14.3L1.7,15l2.6-2.6c1.1,0.7,2.4,1,3.7,1.1c3.3-0.1,6.3-2.2,7.5-5.3 C15.5,8.1,15.5,7.9,15.5,7.8z M10,8c0,1.1-0.9,2-2,2c-0.3,0-0.7-0.1-1-0.3L9.7,7C9.9,7.3,10,7.6,10,8z M8,12.5c-1,0-2.1-0.3-3-0.8 l1.3-1.3c1.4,0.9,3.2,0.6,4.2-0.8c0.7-1,0.7-2.4,0-3.4l1.4-1.4c1.1,0.8,2,1.9,2.6,3.2C13.4,10.5,10.6,12.5,8,12.5z` | MCP code_search: "view off", "view--off" (.../svg/16/view--off.svg) |
| (extra) `Minimize` | EXISTS (`name: minimize`), 16px. Candidate replacement for `Subtract` as the minimize action | `Minimize` | viewBox `0 0 16 16`; `<polygon points="2,9 2,10 5.3,10 1,14.3 1.7,15 6,10.7 6,14 7,14 7,9"/>` + `<polygon points="14,7 14,6 10.7,6 15,1.7 14.3,1 10,5.3 10,2 9,2 9,7"/>` | MCP code_search: "minimize" (.../svg/16/minimize.svg) |

Icon sizing guidance confirmed: 16px and 20px icons pair with 14px and 16px IBM Plex; Carbon components typically use 16px artboards (`C/foundations/icons/guidelines/#sizing`).

## Gray 90 layer collision check

**Result: cannot be fully determined from the MCP. No collision is evidenced; the check is incomplete.**

What the MCP confirms:
- Gray 90: `$background` = `#262626`. First layer (`$layer-01`) = palette step Gray 80, a different step from the background, so `$background` and `$layer-01` do not share a value.
- Gray 100: `$background` = `#161616`. `$layer-01` = Gray 90, so they do not share a value.
- Dark-theme rule: "layers become one step lighter with each added layer", and the selected state is "one full step lighter" than enabled. By that rule `$layer-selected-01` differs from `$layer-01` in both themes.
- `$layer-hover-01`: the MCP gives no rule or value. Whether it equals `$layer-selected-01` (a collision) in either theme is **unverified**.

No hex was returned for any layer token except `$background`, so no pairwise hex comparison was possible. Ticket checkbox "flags any two Gray 90 layers that share a color" stays open until hover and selected hexes come from the owner or a source that has them.

## New gaps

Each gap lists the queries tried (all MCP).

1. **Hex values for 17 of 18 tokens in each theme** (`$layer-01`, `$layer-hover-01`, `$layer-selected-01`, `$border-subtle`, `$border-strong`, `$border-inverse`, `$text-primary`, `$text-secondary`, `$text-placeholder`, `$icon-primary`, `$icon-secondary`, `$field`, `$background-hover`, `$background-active`, `$focus`, plus `$highlight`, badge token). Queries: docs_search "color tokens Gray 100 theme layer-01 layer-hover-01 layer-selected-01 background hex"; "Gray 90 theme color tokens hex values"; "layer-selected-01 hex" (component_id color); "$border-inverse $border-subtle $border-strong token value"; "core tokens $text-primary ... #f4f4f4 #c6c6c6"; "color tokens table ... #262626 #333333 #393939" (page_type tokens); "Gray 100 $layer-01 #262626 hover selected"; code_search "carbon theme g100 tokens layer-01 layer-selected-01 border-inverse" (returned only Layer/Theme component stories, no token values). The color Tokens tab (`C/foundations/color/tokens/`) is indexed but its chunks contain only headings, no token table.
2. **`$highlight`**: no result for it. Query: docs_search "highlight token search match text highlight color" (no `$highlight` token anywhere).
3. **Badge indicator color token and value**: queries "badge indicator", "badge with number color" (site_area core), "badge indicator with number color token" (page_type status-indicators), "notification badge color support-error red badge number". Only the pattern description came back.
4. **`$border-tile`** hex (the tile's resting border token): see gap 1 queries.
5. **`$label-01`** size, line height, weight, letter spacing: queries "type tokens body-compact-01 label-01 font-size line-height letter-spacing", "typography type sets body-compact-01 label-01 productive type tokens table" (component_id typography), "label-01 12px line-height ..." , "body-compact-01 label-01 type token table ..." (page_type type-sets). Only `$label-02`, `$helper-text-01` appeared.
6. **Line height and letter spacing** for `$body-compact-01` and `$body-compact-02`: same queries as gap 5. Type-sets page chunks contain headings only.
7. **Selectable Tile border width**: queries "selectable tile", "selectable tile typography", plus structure chunk. Not stated.
8. **Button heights** (extra small, small, medium) and icon-only button width: queries "ghost icon-only button sizes", "button size small 32px icon only button width height", "Button sizes small medium large extra large heights", "Size button height sm 32 ...", "Size Height (px/rem) extra small 24 1.5 ..." (button spec), "Icon button size ..." (component_id icon-button, returned unrelated). The spec "Size" section is not in the returned chunks.
9. **Search field text type token / size and border-bottom width**: queries "search typography structure size ...", "Search typography font-size placeholder text type token body-compact-01". Only color and height chunks returned.
10. **Icon `Subtract`**: not found (queries "Subtract", "subtract", "subtract--alt"). `Minimize` exists as an alternative (see Notes).
11. **`Close` 16px SVG**: only the 32px SVG was returned. A 16px asset was not returned (queries "Close" only).
12. **1px "condensed gutter"** between tiles: no Carbon token for 1px. Query: docs_search spacing queries; grid page not queried further. Gap #20 in the spec is already a labelled deviation, but its Carbon source is unconfirmed.
13. **Pressed/hover hexes for the ghost button** are the same as `$background-hover` / `$background-active` (gap 1).

## Notes

- **Count**: required values in the ticket scope: 18 color tokens x 2 themes = 36 hex values plus spacing, type, shadow, specs, icons. Confirmed hex values: **2 of 36** (`$background` in each theme). Spacing scale fully confirmed (13 steps). Type: 2 of 3 tokens have size and weight; none have line height or letter spacing. Shadow confirmed. Tile, ghost button, search and icon specs confirmed at token-name level. Icons: 4 of 5 names confirmed (`Subtract` missing).
- **Spec says tile selected = `$layer-selected-01` + `$border-inverse`. Carbon's Selectable Tile selected state lists only a `$border-inverse` border, no selected background.** The `$layer-selected-01` background is the owner's deviation (gap #28), not a Carbon rule. Likewise Carbon tile text is `$text-primary` in all states; the spec's `$text-secondary` when unselected is a deviation.
- **Token names differ**: Carbon's tile spec uses the contextual names `$layer` and `$layer-hover` (marked as changing with the `Layer` level), not `$layer-01` / `$layer-hover-01`. The `-01` forms are the layer-set names (`C/foundations/color/guidelines/#gray-100`). Same for `$field` (contextual) vs `$field-01`. Resting tile border is `$border-tile`, not in the ticket list.
- **`$layer-selected` rule**: Carbon says dark-theme selected is one step lighter; the doc example says "Gray100 selected state is Gray 90", which reads as the background-selected step and not clearly as `$layer-selected-01` (which would be one step above Gray 90). Do not read hex from that sentence.
- **Icon name `Subtract` does not exist in the MCP index.** The spec maps minimize and the minimized status to `Subtract`; `Minimize` exists (diagonal-arrows glyph), but whether the owner wants it is a decision. Not substituted here.
- **`ViewOff` search quirk**: query "ViewOff" returned nothing relevant; "view off" / "view--off" found it. Carbon's slug is `view--off`, export `ViewOff`.
- **`Maximize` glyph** is the diagonal-arrows "expand" shape, not a square. Fine for full screen but check the look before accepting it.
- **Ghost icon-only padding** is documented as 16px left/right (`$spacing-05`), which with a 16px icon gives a 48px wide control. That is likely why the spec flagged "smallest size / hide at Small"; the MCP does not give the extra-small button's actual dimensions.
- **Search focus**: Carbon search focus is a `$focus` border. The spec uses `$focus` while typing, consistent. The spec's decision #29 (never use `$focus` in tiles) conflicts with Carbon's tile focus state (`$focus` border); this is a labelled deviation.
- **Contextual tokens**: tokens marked `*` in Carbon specs (`$layer`, `$field`, `$border-strong`, `$border-subtle`, `$icon-secondary`, `$border-tile`) change value with Layer nesting. Which layer the switcher sits on affects which hex applies; the spec assumes the `-01` set.
- **Source freshness**: docs chunks last crawled 2026-09-30; icons from v11.120.0 (updated 2026-11-13).

---

## Values from IBM's official Carbon packages (2026-11-29)

The Carbon MCP indexes Carbon's docs text but not its token values, so these come from IBM's published npm packages (maintainer `carbon-design-system`, carbon@us.ibm.com). The owner approved the download. Wherever a value here conflicts with "New gaps" above, these values win.

Sources:
- `@carbon/themes@11.86.0`, file `scss/generated/_themes.scss`, maps `$g100` and `$g90`
- `@carbon/type@11.71.0`, files `scss/_styles.scss` and `scss/_scale.scss`
- `@carbon/icons@11.92.0`, folder `svg/`

### Color tokens

The spec's short names map to Carbon's real token names: `$border-subtle` → `border-subtle-00` (on `$background`) or `border-subtle-01` (on `$layer-01`), `$border-strong` → `border-strong-01`, and `$field` → `field-01`.

| Token | Gray 100 | Gray 90 |
|---|---|---|
| `background` | `#161616` | `#262626` |
| `layer-01` | `#262626` | `#393939` |
| `layer-hover-01` | `#333333` | `#474747` |
| `layer-selected-01` | `#393939` | `#525252` |
| `layer-selected-hover-01` | `#474747` | `#636363` |
| `background-hover` | `rgba(141,141,141,0.16)` | `rgba(141,141,141,0.16)` |
| `background-active` | `rgba(141,141,141,0.4)` | `rgba(141,141,141,0.4)` |
| `gray-60` (palette, `@carbon/colors` `gray60`) | `#6f6f6f` | `#6f6f6f` |
| `link-primary` (Blue 40) | `#78a9ff` | `#78a9ff` |
| `border-subtle-00` | `#393939` | `#525252` |
| `border-subtle-01` | `#525252` | `#6f6f6f` |
| `border-strong-01` | `#6f6f6f` | `#8d8d8d` |
| `border-inverse` | `#f4f4f4` | `#f4f4f4` |
| `border-tile-01` | `#525252` | `#6f6f6f` |
| `text-primary` | `#f4f4f4` | `#f4f4f4` |
| `text-secondary` | `#c6c6c6` | `#c6c6c6` |
| `text-placeholder` | `rgba(244,244,244,0.4)` | `rgba(244,244,244,0.4)` |
| `icon-primary` | `#f4f4f4` | `#f4f4f4` |
| `icon-secondary` | `#c6c6c6` | `#c6c6c6` |
| `field-01` | `#262626` | `#393939` |
| `focus` | `#ffffff` | `#ffffff` |
| `focus-inset` | `#161616` | `#161616` |
| `highlight` | `#001d6c` | `#002d9c` |
| `support-error` | `#fa4d56` | `#ff8389` |

### Layer collision check (resolved)

- Gray 100: background `#161616` → layer `#262626` → hover `#333333` → selected `#393939`. All four are different.
- Gray 90: background `#262626` → layer `#393939` → hover `#474747` → selected `#525252`. All four are different.
- No collisions in either theme.

### Type tokens

The type scale gives 12px at step 1, 14px at step 2 and 16px at step 3.

| Token | Size | Weight | Line height | Letter spacing |
|---|---|---|---|---|
| `label-01` | 12px | Regular | 1.33333 | 0.32px |
| `body-compact-01` (= `body-short-01`) | 14px | Regular | 1.28572 | 0.16px |
| `body-compact-02` (= `body-short-02`) | 16px | Regular | 1.375 | 0 |

### Icons (from `@carbon/icons` `svg/`)

- `Minimize` (replaces `Subtract`, which doesn't exist; owner approved): `svg/16/minimize.svg`
- `Maximize`: `svg/16/maximize.svg`
- `Power`: `svg/16/power.svg`
- `ViewOff`: `svg/16/view--off.svg`
- `Close`: only `svg/32/close.svg` exists (there's no 16px file). Carbon ships it as one artboard, and React renders it at 16 from that same source.

### Component values (from `@carbon/styles@1.120.0`, `scss/components/` and `scss/utilities/_layout.scss`)

| Item | Value | Source |
|---|---|---|
| Selectable Tile, resting | `1px solid transparent` (`1px solid $border-tile` only behind the tile-contrast feature flag) | `components/tile/_tile.scss` `.cds--tile--selectable` |
| Selectable Tile, selected | `1px solid $layer-selected-inverse` | `components/tile/_tile.scss` `.cds--tile--is-selected` |
| `layer-selected-inverse` | Gray 100 `#f4f4f4`, Gray 90 `#f4f4f4` | `@carbon/themes` `_themes.scss` |
| Badge indicator background | `$support-error` (Gray 100 `#fa4d56`, Gray 90 `#ff8389`) | `components/badge-indicator/_badge-indicator.scss` |
| Badge indicator text | `$text-on-color` (`#ffffff` in both) | same |
| Badge indicator size | min 8px (`$spacing-03`), max height 16px (`$spacing-05`) | same |
| Search field bottom border | `1px solid $border-strong` | `components/search/_search.scss` |
| Component heights | xs 24px, sm 32px, md 40px, lg 48px, xl 64px, 2xl 80px | `utilities/_layout.scss` `$layout-tokens` |
| Smallest button | xs, 24px (buttons support xs through 2xl, default lg); icon-only buttons are square | `components/button/_button.scss` |

### Spec corrections from these sources

- **Selected border token:** the selected border is `$layer-selected-inverse`, not `$border-inverse`. Both are `#f4f4f4` in the two grays, so the look doesn't change. Only the cited name does.
- **Minimize icon:** `Minimize` replaces `Subtract` (owner approved).
- **Hover buttons at Small:** the xs button (24px) fits a Small tile (64px minimum height), so the buttons stay visible at Small.

### Remaining gaps

None.

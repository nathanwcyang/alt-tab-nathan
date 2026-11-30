# Spec: Carbon switcher

**Status:** ready-for-agent

## Problem Statement

The switcher's current look is the Fork's Patch on top of Upstream: Clear glass for Titles, the Tint, the sky dark-mode selection highlight, and Geist Sans. Over bright or busy windows it is hard to read: titles and the selected row don't stand out clearly enough. The owner no longer wants a glass look of any kind. They want the switcher to look like IBM's Carbon Design System, dark only, built from Carbon's own published values rather than from values an AI guessed. The owner uses the Titles style every day, so a broken or unreadable switcher costs them dozens of times a day.

## Solution

First, put the switcher back to Upstream's exact look by removing the look half of the Patch. Then restyle the switcher panel, and only the switcher panel, in Carbon's dark themes. Each color, size, spacing and icon is copied from Carbon's official sources (the Carbon MCP server and the carbon-builder skill), and each value is recorded with its Carbon token name and source link. Where Carbon has no rule for a window switcher, the owner has already made the call (see **Gap decisions**), and each one is labelled as a deliberate deviation.

Both Carbon dark themes, Gray 100 and Gray 90, get built. A temporary picker in Settings › Appearance lets the owner compare them live. The winner is then hard-coded and the picker is removed.

The work goes in stages with a stop point. The Titles style ships first, the owner uses it for a day and says go or stop, and only after a go do Thumbnails and App Icons get the Carbon look. All of it happens on a `carbon-ui` branch, so the Personal build on the Personal branch keeps working until the owner chooses to merge.

## User Stories

### Reverting to Upstream
1. As the owner, I want the Fork's look changes (Clear glass for Titles, the Tint, the sky highlight, Geist Sans) removed as one step of their own, so that I have a clean Upstream starting point to roll back to.
2. As the owner, I want the revert to touch only the look half of the Patch, so that the Gate, the disabled updater and the skipped QA panel keep working.
3. As the owner, I want the glossary's Patch definition and the panel background spec updated after the revert, so that the docs describe what the code actually does.
4. As the owner, I want the revert built and checked on its own, so that if the Carbon work goes wrong I can return to exactly this state.

### Branching and safety
5. As the owner, I want all Carbon work on a `carbon-ui` branch made from the Personal branch, so that my everyday Personal build is never affected while work is in progress.
6. As the owner, I want `carbon-ui` pushed to my GitHub Fork, so that the work survives if my Mac fails.
7. As the owner, I want one commit per ticket, so that any single step can be undone on its own.
8. As the owner, I want Upstream Syncs to land on the Personal branch first and then be merged into `carbon-ui`, so that I always know which branch gets which changes.
9. As the owner, who isn't confident with git, I want the agent to run every git command and ask me before each push, so that I never have to type git myself.
10. As the owner, I want a clear go/stop checkpoint after the Titles style is done, so that I can abandon Carbon cheaply if I don't like it after living with it.
11. As the owner, if I say stop, I want `carbon-ui` simply left unmerged (or deleted), so that my Personal build was never touched.

### Carbon sources and faithfulness
12. As the owner, I want every Carbon value pulled from the Carbon MCP or the carbon-builder skill, never from the AI's memory, so that the look stays true to Carbon.
13. As the owner, I want every value stored in one place next to its Carbon token name and source link, so that I (or an agent) can re-check that nothing was invented.
14. As the owner, I want a cited token table built and checked before any Swift is written, so that implementation never stalls on looking up names.
15. As the owner, when the MCP returns nothing for a value, I want it raised to me as a new gap, so that no value is ever quietly guessed.
16. As the owner, I want each gap decision labelled as a deliberate deviation from Carbon, so that a future Sync or Carbon update doesn't make it look like a bug.

### Themes and the comparison picker
17. As the owner, I want both a Gray 100 and a Gray 90 Carbon theme for the switcher, so that I can choose the one that feels right.
18. As the owner, I want a temporary "Carbon theme: Gray 100 / Gray 90" picker in Settings › Appearance, so that I can flip between them over my real windows.
19. As the owner, I want the switcher to change theme the next time I open it after flipping the picker, without restarting, so that comparing is quick.
20. As the owner, once I've chosen, I want the winning theme hard-coded and the picker and its stored preference removed, so that no dead setting is left behind.
21. As the owner, I want the switcher always dark, whatever AltTab's Theme preference or macOS's appearance says, so that I never see a light switcher.
22. As the owner, I want the switcher's system-drawn parts (the search field, scroll indicators) forced dark too, so that nothing in the panel follows a light system appearance.

### Panel
23. As the owner, I want a solid Carbon background with no glass, blur or Tint, so that what's behind the panel never hurts readability.
24. As the owner, I want square panel corners, so that the panel matches Carbon's default shape.
25. As the owner, I want Carbon's floating-menu shadow under the panel, so that it lifts off my windows the way Carbon overlays do.
26. As the owner, I want a 1px `$border-subtle` outline around the panel, so that it doesn't melt into a dark wallpaper.
27. As the owner, I want the panel to stay Carbon-styled with Reduce Transparency and Increase Contrast turned on, so that accessibility settings don't break the look.

### Tiles (Carbon Selectable Tile)
28. As the owner, I want each window's tile styled as a Carbon Selectable Tile, so that the core of the switcher is a real Carbon component spec.
29. As the owner, I want layers in Carbon order (panel `$background`, resting tile `$layer-01`, hovered tile `$layer-hover-01`, selected tile `$layer-selected-01`), so that depth follows Carbon's layering model.
30. As the owner, I want the selected tile to show both the `$layer-selected-01` background and a `$layer-selected-inverse` border, so that I can find the selection in half a second mid-Cmd-Tab.
31. As the owner, I want the selected border drawn inside the tile, so that it never touches or doubles up with neighbouring tiles.
32. As the owner, I want no checkmark on the selected tile, so that a switcher with one selection at all times isn't cluttered.
33. As the owner, I want tiles 1px apart (Carbon's condensed gutter), so that the switcher reads as one block and fits more windows.
34. As the owner, I want 16px (`$spacing-05`) padding inside tiles, so that spacing follows the Selectable Tile spec.
35. As the owner, I want AltTab's own arrangement of thumbnail, icon and title inside each tile kept as it is, so that the switcher still works exactly as I'm used to.
36. As the owner, I want the keyboard selection always shown in the selected style, so that moving with Tab is the main thing I see.
37. As the owner, I want hovering over any other tile to show only the hover background, so that the mouse never competes with the keyboard selection.
38. As the owner, I want Carbon's `$focus` ring never used in the switcher, so that the selection isn't shown twice in two different ways.
39. As the owner, I want unselected titles in `$text-secondary` and the selected title in `$text-primary`, so that titles follow Carbon's selected-state color rule.
40. As the owner, if two layers come out the same color in Gray 90, I want that flagged before it's built, so that tiles never vanish into the panel.

### Typography
41. As the owner, I want IBM Plex Sans bundled with the app and used for all switcher text, so that the type is Carbon's typeface.
42. As the owner, I want Small, Medium and Large to use Carbon's label-01 (12px), body-compact-01 (14px) and body-compact-02 (16px), so that each AltTab size is a real Carbon text style.
43. As the owner, I want the IBM Plex Sans license bundled alongside the font files, so that bundling it is properly licensed.
44. As the owner, I want text in scripts IBM Plex Sans doesn't cover to fall back to macOS's normal fallback font, so that no title ever shows as empty boxes.
45. As the owner, I want to be able to switch back to Geist later as a separate change, so that the font choice isn't locked in.

### Icons, buttons and badges
46. As the owner, I want the hover buttons (close, minimize, full screen, quit) shown as Carbon ghost icon-only buttons, so that they match Carbon instead of macOS's colored circles.
47. As the owner, I want those buttons to use Carbon's ghost icon-button states (hover `$background-hover`, pressed `$background-active`), so that they respond like Carbon buttons.
48. As the owner, I want the button icons to be Carbon's `Close`, `Minimize`, `Maximize` and `Power`, so that each action has a recognisable Carbon icon.
49. As the owner, I want Carbon's smallest button size used at Small, or the buttons hidden at Small if even that doesn't fit inside the tile, so that buttons never spill out of a tile.
50. As the owner, I want the status icons shown as Carbon icons (`ViewOff` for hidden, `Minimize` for minimized, `Maximize` for full screen), so that statuses match Carbon.
51. As the owner, I want the Space number shown as plain 12px Carbon text, so that it stays light and readable.
52. As the owner, I want the same Carbon icon used for an action and for its matching status, so that each meaning has exactly one icon, as in Carbon.
53. As the owner, I want the Dock count badge drawn as Carbon's badge indicator (with number) in Carbon's badge color, so that counts look like Carbon notifications.
54. As the owner, I want icons that stay sharp on Retina and non-Retina screens, so that the icons are crisp at every size.
55. As the owner, I want every icon name checked in the Carbon MCP before it's used, so that no icon name is guessed.

### Search
56. As the owner, I want the search field styled with Carbon's Search spec (`$field` background, `$border-strong` bottom border, `$text-placeholder`, `$icon-secondary`, `$focus` while typing), so that search looks like Carbon.
57. As the owner, I want matched letters in search results shown with Carbon's `$highlight` color if it exists, or else in bold `$text-primary`, so that matches stand out without using non-Carbon yellow.

### Thumbnails, app icons and the windowless indicator
58. As the owner, I want window thumbnails and app icons shown exactly as they are, so that the real content of my windows is never restyled.
59. As the owner, I want the shadow under icons and thumbnails removed, so that nothing non-Carbon is left on the solid background.
60. As the owner, I want the windowless-app indicator to follow the same Carbon text and layer rules as other tiles, so that apps without windows look consistent.

### Staging across styles
61. As the owner, I want the Titles style to get the full Carbon look first, so that I can judge Carbon on the style I use every day.
62. As the owner, after I say go, I want Thumbnails to get the Carbon look, so that it matches Titles.
63. As the owner, after I say go, I want App Icons to get the Carbon look, so that no style is left looking old.
64. As the owner, I want every style at every size (Small, Medium, Large) covered, so that I never land on an unfinished combination.

### Speed and quality
65. As the owner, I want the switcher to open as fast as it does today, so that the restyle never makes Cmd-Tab feel slower.
66. As the owner, I want the switcher to keep appearing instantly, with no fade or slide, so that frequent use stays snappy.
67. As the owner, I want every text/background pair checked for contrast, so that secondary titles stay readable on both grays.
68. As the owner, I want 1px lines to look crisp on every display I connect, so that outlines and gutters never blur.
69. As the owner, I want a screenshot checklist covering every style, size and state, so that "done" means something I can check.

### Merging and the Personal build
70. As the owner, once I'm happy, I want `carbon-ui` merged into the Personal branch and the Personal build rebuilt and reinstalled, so that my everyday AltTab gets the Carbon look.
71. As the owner, I want the glossary to describe the Carbon look as part of the Patch after the merge, so that future sessions understand the Fork correctly.

## Implementation Decisions

- **Approach: Carbon tokens and specs, not Carbon components.** Carbon's components are React and Web Components, and AltTab is native AppKit. The switcher keeps its AppKit views. Only Carbon's design tokens and written component specs are translated into AppKit values. There is no WebView.
- **Scope:** only the switcher panel and its contents. The Settings window is untouched except for the temporary theme picker. The menu-bar menu and the Pro and onboarding popovers are untouched.
- **Ordering:**
  1. Revert the look half of the Patch to Upstream's exact look, in its own commit.
  2. Build the cited token table.
  3. Add the Carbon look module and resolver, then apply them to Titles with the Gray 100/90 picker.
  4. Go/stop checkpoint.
  5. Thumbnails.
  6. App Icons.
  7. Pick the theme, then remove the picker.
  8. Merge into the Personal branch.
- **Upstream's look after the revert:** on macOS 26 this is Regular glass for Thumbnails and Titles, and Clear glass for App Icons. The revert is a safety checkpoint and the clean base for Syncs. It isn't meant to be used day to day.
- **One Carbon look module (new code, isolated from Upstream):**
  - It holds every Carbon value: colors for both Gray 100 and Gray 90, spacing, type sizes and weights, border widths, the shadow, and icon names.
  - Each value is keyed by its official Carbon token name (for example `$layer-selected-01`), and carries its source link and token name next to it.
  - Upstream's switcher files get small hooks that read from this module, and are otherwise changed as little as possible, so that Syncs conflict in only a few lines.
- **Carbon look resolver (the testing seam):** a pure Foundation-only function, in the style of the existing appearance testable helper.
  - **In:** Carbon theme (Gray 100 or Gray 90), switcher style, switcher size, and tile state (resting, hovered or selected).
  - **Out:** the resolved values: background color, border color and width, title color, font size and weight, and padding.
  - The AppKit drawing code just applies what the resolver returns and makes no decisions of its own.
  - Colors are stored as sRGB components and turned into sRGB colors in AppKit, because Carbon's hex values are sRGB.
- **Token table:** built and checked in the MCP before any Swift, as the first ticket after the revert. It covers:
  - every layer, text, border, field, icon and highlight token for both grays
  - the spacing scale entries used
  - type tokens label-01, body-compact-01 and body-compact-02
  - the floating-menu shadow
  - the Selectable Tile, ghost icon-button and Search specs
  - the badge indicator color
  - Carbon's smallest button size
  - every icon name

  A value the MCP can't confirm goes back to the owner as a new gap.
- **Theme selection:** a temporary stored preference "Carbon theme" (Gray 100 or Gray 90), shown as a picker in Settings › Appearance. A final ticket hard-codes the winner and removes the picker, its preference key and any stored value. AltTab's existing Theme preference and the macOS appearance are ignored by the switcher.
- **Forced dark:** the switcher panel uses a dark system appearance, so that system-drawn controls inside it (the search field, scrollers) render dark.
- **Panel:**
  - solid `$background`, with no glass, blur or Tint
  - 0px corners
  - shadow `0 2px 6px rgba(0,0,0,0.2)`, Carbon's floating-menu shadow, replacing the system window shadow
  - 1px `$border-subtle` outline
- **Tiles:** these follow the Carbon Selectable Tile spec.
  - **Layers:** resting `$layer-01`, hover `$layer-hover-01`, selected `$layer-selected-01` plus a `$layer-selected-inverse` border drawn inside the tile.
  - **Focus:** `$focus` is not used.
  - **Spacing:** 16px (`$spacing-05`) padding and a 1px gap between tiles.
  - **Checkmark:** none.
  - **Text color:** titles are `$text-secondary`, or `$text-primary` when the tile is selected.
  - **Layout:** AltTab's own arrangement inside the tile is kept.
- **Selection rule:** the keyboard selection is always drawn in the selected style. Mouse hover over a different tile shows only the hover background. A tile is never drawn both hovered and selected.
- **Typography:**
  - IBM Plex Sans is bundled with its OFL license file, at Regular, plus SemiBold if the bold search fallback or a type token needs it.
  - Small, Medium and Large map to 12px, 14px and 16px (label-01, body-compact-01 and body-compact-02), each with Carbon's line height.
  - Scripts IBM Plex Sans doesn't cover use the normal macOS fallback font.
  - Geist and its loading code are removed by the revert.
- **Icons:**
  - Each icon is a Carbon icon, taken from the MCP's SVG and stored in the repo as a vector PDF template image, following the repo's assets-optimization skill.
  - The template images are tinted with Carbon icon tokens.
  - The mapping is: close `Close`, minimize `Minimize`, full screen `Maximize`, quit `Power`, hidden status `ViewOff`, minimized status `Minimize`, full-screen status `Maximize`. The Space number is plain 12px text.
- **Hover buttons:** these are Carbon ghost icon-only buttons (hover `$background-hover`, pressed `$background-active`), at Carbon's smallest button size. If that size doesn't fit inside a Small tile, the hover buttons are hidden at Small.
- **Dock badge:** Carbon badge indicator (with number) in Carbon's badge color token.
- **Search:**
  - The field follows Carbon's Search spec.
  - Matched letters use `$highlight` if Carbon has it, otherwise bold `$text-primary`.
  - The yellow highlight is removed.
- **Thumbnails and app icons:** they're drawn unchanged, and the shadow under them is removed.
- **Motion:** none. The switcher keeps appearing and disappearing instantly, as in Upstream.

### Gap decisions (deliberate deviations, all approved by the owner)

| # | Gap | Decision |
|---|-----|----------|
| 16 | Panel corners | Square, 0px |
| 17 | Panel shadow | Carbon floating-menu shadow `0 2px 6px rgba(0,0,0,0.2)` |
| 18 | Panel outline | ~~1px `$border-subtle-00`~~ replaced by #43 |
| 19 | Selectable Tile checkmark | Dropped |
| 20 | Gap between tiles | Condensed grid gutter, 1px |
| 21 | Text per AltTab size | 12 / 14 / 16px (label-01 / body-compact-01 / body-compact-02) |
| 22 | Shadow under icons and thumbnails | Removed |
| 23 | Icon per action and status | As in the icon mapping above, each name checked in the MCP |
| 24 | Badge color | Carbon's badge indicator color token |
| 25 | Search match highlight | `$highlight`, otherwise bold `$text-primary` |
| 26 | Open and close animation | None (instant) |
| 27 | In-tile layout | AltTab's own, with 16px padding |
| 28 | Selected tile | `$layer-selected-01` background plus `$layer-selected-inverse` border, drawn inside |
| 29 | Hover vs keyboard selection | Selection always wins; hover background only on other tiles; `$focus` unused |
| 34 | Buttons at Small | Carbon's smallest button size, hidden if it doesn't fit |
| 35 | Same icon for an action and its status | Allowed |
| 37 | Gap between status icons, and between an icon and the title | 4px (`$spacing-02`) |
| 38 | "On every Space" status (no Carbon icon exists) | Upstream's star glyph, drawn in the Carbon icon color |
| 39 | Hover buttons in Titles | None, as in Upstream (Titles never shows them); they become Carbon ghost buttons in the Thumbnails ticket |
| 40 | Typeface (owner tailoring after the ticket 09 trial) | Apple's system font (SF Pro) at Carbon's sizes and line heights; letter spacing per #44; IBM Plex Sans removed |
| 41 | Gap between the app icon and the title | 16px around the icon inside the icon block, then 16px (`$spacing-05`) from the block to the title, as in Carbon's Contained List |
| 42 | Block behind each app icon (no Carbon rule) | A solid column in the theme's `$background` (Gray 100 `#161616`; Gray 90 theme `#262626`), flush with the row's leading edge, the full height of the row, 16px wider than the icon on each side; it merges with the gaps into one dark strip, and the selected border runs over it (was Gray 60 until the owner compared both) |
| 43 | Outline around the panel (reverses #18) | None: the rows run to the panel edge; only the 1px gaps between rows remain |
| 44 | Letter spacing with SF Pro | 0.5px at every size, picked by eye from rendered samples because SF Pro read cramped at 12–16pt (Carbon's own 0.32px still felt tight); not a Carbon value |
| 45 | Selected row color (decided early, from ticket 09) | Option C: `$layer-selected-01` fill with a 1px `$link-primary` border (Carbon Blue 40, `#78a9ff`) |
| 46 | Selected border vs the 1px gaps | The selected row's border extends 1px over the gap to each neighbouring row, replacing the dark line above and below; at the first and last rows it stays inside the row. In the Thumbnails grid the same rule holds on all four sides: it extends over the gap on each side where a neighbouring tile lies, and never past the panel |
| 47 | Block behind the app icon in Thumbnails (owner decision, ticket 10) | The same `$background` block as #42, but only as tall as the tile's header row (the icon or title row plus the tile's 16px padding above and below), not the full tile, because the window's picture fills the rest; 16px wider than the icon on each side, flush with the tile's leading and top edges, with the title 16px after it. Titles keeps the full-height column |
| 36 | Panel padding between the outline and the rows | 0: rows run edge to edge just inside the 1px outline, as in a Carbon menu (found in the ticket 04 preview; Upstream's 18pt had been kept by mistake) |

## Testing Decisions

- **What makes a good test here:** it checks what the resolver returns for a given input (theme, style, size, state), never how the views are built. It compares against the cited token table, so a test fails if a value drifts from Carbon.
- **Automatic seam: the Carbon look resolver.** Unit tests cover:
  - Each theme × style × size × state returns the expected tokens (for example: Gray 90, Titles, Medium, selected → `$layer-selected-01` background, `$layer-selected-inverse` border, 14px, `$text-primary`).
  - Selected wins over hovered.
  - The forced-dark switcher ignores the Theme preference.
  - Small, Medium and Large map to the right type tokens.
  - Every value in the Carbon look module has a token name and a source link (the "did the AI invent anything" check).
  - No two layers in either gray share the same color.
- **Prior art:** the existing appearance testable helper and its tests (pure Foundation logic tested in XCTest, so it runs in CI on macOS 15), and the repo's specs/tests/implementation pattern.
- **Manual seam: screenshot scenarios** in the switcher panel's Specs.md, replacing today's glass, Tint and Clear-glass scenarios. They cover:
  - every style × size, in each state: resting, hover, selected, hover beside selected, search with matches, and a windowless app
  - over a pure white window and a busy photo
  - with Reduce Transparency and Increase Contrast on
  - on a non-Retina or scaled display, to check 1px lines and icon sharpness
  - the Gray 100/90 picker flip
  - IBM Plex Sans rendering, and the fallback for a CJK or Arabic window title
  - that opening the switcher with 30+ windows doesn't feel slower than before
- **The revert ticket** is checked by comparing it to Upstream's look on macOS 26, using the existing panel background scenarios as they stood before the Fork changed them.

## Out of Scope

- A light Carbon theme (White, Gray 10).
- Restyling the Settings window, the menu-bar menu, onboarding, or the Pro popovers (except for the temporary picker).
- Carbon components through a WebView.
- Changing how the switcher works (layout logic, keyboard behavior, search behavior, window ordering).
- Restyling window thumbnails or app icons themselves.
- Animation of any kind.
- Extra Carbon parts not decided here (Tag, Tooltip, Plex Mono, motion tokens). These are possible later follow-ups.
- Publishing the Carbon token module as a reusable or open-source package.
- Tailoring to the owner's own taste. That comes after this spec is complete.

## Further Notes

- **Stop point:** the go/stop checkpoint comes after Titles plus the picker. Saying stop costs nothing, because the Personal branch and the Personal build are untouched until the final merge.
- **Sync rule while this is open:** Syncs go into the Personal branch first, which is then merged into `carbon-ui`.
- **Skills to use:** the carbon-builder skill and the Carbon MCP are the primary sources. Emil Kowalski's and Jakub Krehel's skills (better-colors, better-typography, better-ui, emil-design-eng) may only *suggest* answers to new gaps, which the owner then approves. They never set values directly.
- **Unchecked when this spec was written:** whether `$highlight`, the badge color token, Carbon's smallest button size, and the icon names `Close`, `Minimize`, `Maximize`, `Power` and `ViewOff` exist. The token-table ticket confirms each one.
- **Glossary terms to add to CONTEXT.md as they become real:** Carbon look, Carbon theme (Gray 100 / Gray 90), Token table.

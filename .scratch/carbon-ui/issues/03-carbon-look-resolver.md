# 03: Carbon look module and resolver, with tests

**Suggested model:** Opus (sets the pattern every later ticket copies)

**What to build:** The single Carbon look module, holding the values from the token table, each next to its token name and source link. Also the pure Carbon look resolver. Given a Carbon theme, switcher style, switcher size and tile state (resting, hovered, selected), the resolver returns the resolved look: background color, border color and width, title color, font size and weight, and padding. Colors are stored as sRGB components. Foundation only, no AppKit, so it runs in CI on macOS 15. Nothing in the app reads from it yet.

**Blocked by:** 02

**Status:** ready-for-agent

- [x] Gray 100 values in the module match the token table exactly. Gray 90 values may be left empty or listed, depending on what ticket 02 confirmed.
- [x] Resolver follows the spec: panel `$background`, resting `$layer-01`, hovered `$layer-hover-01`, selected `$layer-selected-01` plus a `$layer-selected-inverse` border drawn inside, `$focus` unused, titles `$text-secondary`/`$text-primary`, sizes 12/14/16, padding 16px
- [x] A tile that is both hovered and selected resolves as selected
- [x] Unit tests cover style × size × state, the selection rule, the type mapping, and that no two layers share a color
- [x] A unit test fails if any value in the module is missing its token name or source link
- [x] Follows the repo's specs/tests/implementation pattern, with a Specs.md for the resolver
- [x] Tests pass. One commit.

import XCTest

final class CarbonLookResolverTests: XCTestCase {
    /// Hex values copied from `.scratch/carbon-ui/token-table.md`, not from `CarbonLook`.
    private let tableHex: [CarbonTheme: [String: Int]] = [
        .gray100: [
            "$background": 0x161616, "$layer-01": 0x262626, "$layer-hover-01": 0x333333, "$layer-selected-01": 0x393939,
            "$layer-selected-inverse": 0xf4f4f4, "$link-primary": 0x78a9ff, "$border-subtle-00": 0x393939, "$border-subtle-01": 0x525252,
            "$border-strong-01": 0x6f6f6f, "$text-primary": 0xf4f4f4, "$text-secondary": 0xc6c6c6,
            "$icon-primary": 0xf4f4f4, "$icon-secondary": 0xc6c6c6, "$field-01": 0x262626,
            "$highlight": 0x001d6c, "$focus": 0xffffff, "$support-error": 0xfa4d56, "$text-on-color": 0xffffff,
        ],
        .gray90: [
            "$background": 0x262626, "$layer-01": 0x393939, "$layer-hover-01": 0x474747, "$layer-selected-01": 0x525252,
            "$layer-selected-inverse": 0xf4f4f4, "$link-primary": 0x78a9ff, "$border-subtle-00": 0x525252, "$border-subtle-01": 0x6f6f6f,
            "$border-strong-01": 0x8d8d8d, "$text-primary": 0xf4f4f4, "$text-secondary": 0xc6c6c6,
            "$icon-primary": 0xf4f4f4, "$icon-secondary": 0xc6c6c6, "$field-01": 0x393939,
            "$highlight": 0x002d9c, "$focus": 0xffffff, "$support-error": 0xff8389, "$text-on-color": 0xffffff,
        ],
    ]
    private let tableTranslucent: [String: CarbonColor] = [
        "$text-placeholder": .rgba(244, 244, 244, 0.4),
        "$background-hover": .rgba(141, 141, 141, 0.16),
        "$background-active": .rgba(141, 141, 141, 0.4),
    ]

    func testPaletteMatchesTokenTable() {
        for theme in CarbonTheme.allCases {
            let entries = colorEntries(CarbonLook.palette(theme))
            // A token can serve more than one role (the icon block reuses `$background`), so count distinct tokens.
            XCTAssertEqual(Set(entries.map(\.token)).count, tableHex[theme]!.count + tableTranslucent.count, "\(theme)")
            for entry in entries {
                let expected = tableHex[theme]![entry.token].map { CarbonColor.hex($0) } ?? tableTranslucent[entry.token]
                XCTAssertEqual(entry.value, expected, "\(theme) \(entry.token)")
            }
        }
    }

    func testEveryValueHasTokenNameAndSource() {
        let containers: [Any] = [CarbonLook.gray100, CarbonLook.gray90, CarbonLook.metrics, CarbonLook.icons]
        for container in containers {
            for child in Mirror(reflecting: container).children {
                guard let cited = child.value as? CarbonCited else {
                    XCTFail("\(child.label ?? "?") is not a CarbonToken")
                    continue
                }
                XCTAssertFalse(cited.token.trimmingCharacters(in: .whitespaces).isEmpty, child.label ?? "?")
                XCTAssertFalse(cited.source.trimmingCharacters(in: .whitespaces).isEmpty, child.label ?? "?")
            }
        }
    }

    func testLayersNeverShareAColor() {
        for theme in CarbonTheme.allCases {
            let p = CarbonLook.palette(theme)
            let layers = [p.background, p.layer01, p.layerHover01, p.layerSelected01].map { $0.value }
            for i in layers.indices {
                for j in layers.indices where i < j {
                    XCTAssertNotEqual(layers[i], layers[j], "\(theme) layers \(i) and \(j)")
                }
            }
        }
    }

    func testEveryStyleSizeAndState() {
        let expectedBackground: [CarbonTheme: [CarbonTileState: Int]] = [
            .gray100: [.resting: 0x262626, .hovered: 0x333333, .selected: 0x393939],
            .gray90: [.resting: 0x393939, .hovered: 0x474747, .selected: 0x525252],
        ]
        let expectedSize: [CarbonSize: Double] = [.small: 12, .medium: 14, .large: 16]
        for theme in CarbonTheme.allCases {
            for style in AppearanceStylePreference.allCases {
                for size in CarbonSize.allCases {
                    for state in CarbonTileState.allCases {
                        let look = CarbonLookResolver.tile(theme, style, size, state)
                        let label = "\(theme) \(style) \(size) \(state)"
                        let selected = state == .selected
                        XCTAssertEqual(look.background, .hex(expectedBackground[theme]![state]!), label)
                        XCTAssertEqual(look.border, selected ? .hex(0x78a9ff) : nil, label)
                        XCTAssertEqual(look.borderWidth, selected ? 1 : 0, label)
                        XCTAssertEqual(look.title, .hex(selected ? 0xf4f4f4 : 0xc6c6c6), label)
                        XCTAssertEqual(look.icon, .hex(selected ? 0xf4f4f4 : 0xc6c6c6), label)
                        XCTAssertEqual(look.font.size, expectedSize[size], label)
                        XCTAssertEqual(look.padding, 16, label)
                    }
                }
            }
        }
    }

    func testSelectedWinsOverHovered() {
        XCTAssertEqual(CarbonLookResolver.state(isSelected: true, isHovered: true), .selected)
        XCTAssertEqual(CarbonLookResolver.state(isSelected: true, isHovered: false), .selected)
        XCTAssertEqual(CarbonLookResolver.state(isSelected: false, isHovered: true), .hovered)
        XCTAssertEqual(CarbonLookResolver.state(isSelected: false, isHovered: false), .resting)
        let both = CarbonLookResolver.state(isSelected: true, isHovered: true)
        XCTAssertEqual(CarbonLookResolver.tile(.gray90, .titles, .medium, both), CarbonLookResolver.tile(.gray90, .titles, .medium, .selected))
    }

    func testTypeMapping() {
        XCTAssertEqual(CarbonLookResolver.font(.small), CarbonType(size: 12, weight: 400, lineHeight: 1.33333, letterSpacing: 0.32))
        XCTAssertEqual(CarbonLookResolver.font(.medium), CarbonType(size: 14, weight: 400, lineHeight: 1.28572, letterSpacing: 0.16))
        XCTAssertEqual(CarbonLookResolver.font(.large), CarbonType(size: 16, weight: 400, lineHeight: 1.375, letterSpacing: 0))
    }

    func testSizeMapping() {
        XCTAssertEqual(CarbonLookResolver.size(.small), .small)
        XCTAssertEqual(CarbonLookResolver.size(.medium), .medium)
        XCTAssertEqual(CarbonLookResolver.size(.large), .large)
        XCTAssertEqual(CarbonLookResolver.size(.auto), .large)
    }

    func testLineHeightInPoints() {
        XCTAssertEqual(CarbonLookResolver.lineHeight(CarbonLookResolver.font(.small)), 16)
        XCTAssertEqual(CarbonLookResolver.lineHeight(CarbonLookResolver.font(.medium)), 18)
        XCTAssertEqual(CarbonLookResolver.lineHeight(CarbonLookResolver.font(.large)), 22)
    }

    func testPanel() {
        for (theme, background, outline) in [(CarbonTheme.gray100, 0x161616, 0x393939), (.gray90, 0x262626, 0x525252)] {
            let panel = CarbonLookResolver.panel(theme)
            XCTAssertEqual(panel.background, .hex(background), "\(theme)")
            XCTAssertEqual(panel.outline, .hex(outline), "\(theme)")
            XCTAssertEqual(panel.outlineWidth, 0, "\(theme)")
            XCTAssertEqual(panel.cornerRadius, 0, "\(theme)")
            XCTAssertEqual(panel.shadow, CarbonShadow(x: 0, y: 2, blur: 6, spread: 0, color: .rgba(0, 0, 0, 0.2)), "\(theme)")
        }
    }

    func testIconsAreTheTableNamesAndBundledTemplates() {
        let icons = CarbonLook.icons
        let all = [icons.viewOff, icons.minimize, icons.maximize, icons.search, icons.close, icons.power]
        XCTAssertEqual(all.map(\.token), ["ViewOff", "Minimize", "Maximize", "Search", "Close", "Power"])
        for icon in all {
            let artboard = icon.token == "Close" ? "32" : "16"
            XCTAssertTrue(icon.source.hasPrefix("@carbon/icons@11.92.0 svg/\(artboard)/"), icon.token)
            XCTAssertTrue(icon.value.hasSuffix("Template"), icon.token)
        }
    }

    func testCarbonStyles() {
        XCTAssertTrue(CarbonLookResolver.isCarbon(.titles))
        XCTAssertTrue(CarbonLookResolver.isCarbon(.thumbnails))
        XCTAssertFalse(CarbonLookResolver.isCarbon(.appIcons), "App Icons stays Upstream until ticket 11")
    }

    func testThumbnailsTiles() {
        for theme in CarbonTheme.allCases {
            for size in CarbonSize.allCases {
                for state in CarbonTileState.allCases {
                    XCTAssertEqual(CarbonLookResolver.tile(theme, .thumbnails, size, state), CarbonLookResolver.tile(theme, .titles, size, state),
                                   "\(theme) \(size) \(state)")
                }
            }
        }
        let sizes: [AppearanceSizePreference: Double] = [.small: 12, .medium: 14, .large: 16, .auto: 16]
        for (size, points) in sizes {
            XCTAssertEqual(CarbonLookResolver.font(CarbonLookResolver.size(size)).size, points, "\(size)")
        }
    }

    func testIconButton() {
        for theme in CarbonTheme.allCases {
            let rest = CarbonLookResolver.iconButton(theme, isHovered: false, isPressed: false)
            XCTAssertEqual(rest, CarbonIconButtonLook(background: nil, icon: .hex(0xf4f4f4), size: 24, iconSize: 16), "\(theme)")
            XCTAssertEqual(CarbonLookResolver.iconButton(theme, isHovered: true, isPressed: false).background, .rgba(141, 141, 141, 0.16), "\(theme)")
            XCTAssertEqual(CarbonLookResolver.iconButton(theme, isHovered: false, isPressed: true).background, .rgba(141, 141, 141, 0.4), "\(theme)")
            XCTAssertEqual(CarbonLookResolver.iconButton(theme, isHovered: true, isPressed: true).background, .rgba(141, 141, 141, 0.4), "pressed wins")
        }
    }

    func testIconBlockHeight() {
        XCTAssertEqual(CarbonLookResolver.iconBlockHeight(.titles, tileHeight: 62, headerHeight: 30), 62, "Titles: the full row")
        XCTAssertEqual(CarbonLookResolver.iconBlockHeight(.thumbnails, tileHeight: 300, headerHeight: 28), 60, "Thumbnails: the header only")
    }

    func testSelectionBorderFrame() {
        // A 2 × 2 grid with 1px gutters, inside a document that has a 1px gutter on its outer edges too.
        let bounds = CGRect(x: 0, y: 0, width: 203, height: 103)
        let tiles = [CGRect(x: 1, y: 1, width: 100, height: 50), CGRect(x: 102, y: 1, width: 100, height: 50),
                     CGRect(x: 1, y: 52, width: 100, height: 50), CGRect(x: 102, y: 52, width: 100, height: 50)]
        let grow = { (tile: CGRect, neighbours: [CGRect]) in
            CarbonLookResolver.selectionBorderFrame(tile, neighbours: neighbours, bounds: bounds, gutter: 1)
        }
        XCTAssertEqual(grow(tiles[0], tiles), CGRect(x: 1, y: 1, width: 101, height: 51), "only right and down, where neighbours are")
        XCTAssertEqual(grow(tiles[3], tiles), CGRect(x: 101, y: 51, width: 101, height: 51), "only left and up")
        XCTAssertEqual(grow(tiles[0], [tiles[0]]), tiles[0], "alone: stays on the tile")
        let centred = CGRect(x: 52, y: 52, width: 100, height: 50)
        XCTAssertEqual(grow(centred, [tiles[0], tiles[1], centred]), CGRect(x: 52, y: 51, width: 100, height: 51), "a short last row: up only")
        let wide = CGRect(x: -5, y: 0, width: 300, height: 103)
        XCTAssertEqual(grow(wide, [CGRect(x: 296, y: 0, width: 10, height: 10)]), bounds, "never leaves the document")
        let rows = [CGRect(x: 0, y: 0, width: 200, height: 40), CGRect(x: 0, y: 41, width: 200, height: 40), CGRect(x: 0, y: 82, width: 200, height: 40)]
        XCTAssertEqual(CarbonLookResolver.selectionBorderFrame(rows[1], neighbours: rows, bounds: CGRect(x: 0, y: 0, width: 200, height: 122), gutter: 1),
                       CGRect(x: 0, y: 40, width: 200, height: 42), "Titles: over the gap above and below")
    }

    func testSearchField() {
        for (theme, field, border, highlight) in [(CarbonTheme.gray100, 0x262626, 0x6f6f6f, 0x001d6c), (.gray90, 0x393939, 0x8d8d8d, 0x002d9c)] {
            for size in CarbonSize.allCases {
                let look = CarbonLookResolver.search(theme, size)
                let label = "\(theme) \(size)"
                XCTAssertEqual(look.background, .hex(field), label)
                XCTAssertEqual(look.border, .hex(border), label)
                XCTAssertEqual(look.borderWidth, 1, label)
                XCTAssertEqual(look.focusBorder, .hex(0xffffff), label)
                XCTAssertEqual(look.focusBorderWidth, 2, label)
                XCTAssertEqual(look.text, .hex(0xf4f4f4), label)
                XCTAssertEqual(look.placeholder, .rgba(244, 244, 244, 0.4), label)
                XCTAssertEqual(look.icon, .hex(0xc6c6c6), label)
                XCTAssertEqual(look.font, CarbonLookResolver.font(size), label)
                XCTAssertEqual(look.height, 40, label)
                XCTAssertEqual(look.padding, 0, label)
            }
            XCTAssertEqual(CarbonLookResolver.searchMatch(theme, isSelected: false).background, .hex(highlight), "\(theme)")
        }
    }

    func testSearchMatch() {
        for theme in CarbonTheme.allCases {
            for selected in [false, true] {
                let look = CarbonLookResolver.searchMatch(theme, isSelected: selected)
                XCTAssertEqual(look.background, CarbonLook.palette(theme).highlight.value, "\(theme) \(selected)")
                XCTAssertNil(look.foreground, "title color stays as it is")
                XCTAssertNil(look.weight)
            }
            let resting = CarbonLookResolver.searchMatch(theme, isSelected: false, selectedRowUsesHighlight: true)
            XCTAssertEqual(resting, CarbonLookResolver.searchMatch(theme, isSelected: false), "only the selected row changes")
            let bold = CarbonLookResolver.searchMatch(theme, isSelected: true, selectedRowUsesHighlight: true)
            XCTAssertEqual(bold, CarbonSearchMatchLook(background: nil, foreground: .hex(0xf4f4f4), weight: 600), "\(theme)")
        }
    }

    func testStatusIconCell() {
        XCTAssertEqual(CarbonLookResolver.statusIconCell(), CGSize(width: 20, height: 16))
    }

    func testBadge() {
        for (theme, background) in [(CarbonTheme.gray100, 0xfa4d56), (.gray90, 0xff8389)] {
            let badge = CarbonLookResolver.badge(theme)
            XCTAssertEqual(badge.background, .hex(background), "\(theme)")
            XCTAssertEqual(badge.text, .hex(0xffffff), "\(theme)")
            XCTAssertEqual(badge.font, CarbonType(size: 12, weight: 400, lineHeight: 1.33333, letterSpacing: 0.32), "\(theme)")
        }
    }

    func testBadgeSize() {
        let badge = CarbonLookResolver.badge(.gray100)
        XCTAssertEqual(CarbonLookResolver.badgeSize(badge, textWidth: 0), CGSize(width: 8, height: 8), "no text: Carbon's dot")
        XCTAssertEqual(CarbonLookResolver.badgeSize(badge, textWidth: 7.2), CGSize(width: 16, height: 16), "one digit")
        XCTAssertEqual(CarbonLookResolver.badgeSize(badge, textWidth: 28.5), CGSize(width: 37, height: 16), "four digits, rounded up")
    }

    private func colorEntries(_ palette: CarbonPalette) -> [CarbonToken<CarbonColor>] {
        Mirror(reflecting: palette).children.compactMap { $0.value as? CarbonToken<CarbonColor> }
    }
}

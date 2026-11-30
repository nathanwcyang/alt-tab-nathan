import Foundation

/// Every Carbon value the switcher uses, each next to its Carbon token name and the source it was copied
/// from. Values come only from `.scratch/carbon-ui/token-table.md`; never add one from memory.
/// Foundation only (no AppKit), so the unit-tests target compiles it. See `CarbonLookResolverSpecs.md`.
enum CarbonTheme: CaseIterable {
    case gray100
    case gray90
}

/// sRGB components in 0...1, because Carbon's hex values are sRGB.
struct CarbonColor: Equatable {
    let r: Double
    let g: Double
    let b: Double
    let a: Double

    static func hex(_ value: Int) -> CarbonColor {
        rgba((value >> 16) & 0xff, (value >> 8) & 0xff, value & 0xff, 1)
    }

    static func rgba(_ r: Int, _ g: Int, _ b: Int, _ a: Double) -> CarbonColor {
        CarbonColor(r: Double(r) / 255, g: Double(g) / 255, b: Double(b) / 255, a: a)
    }
}

struct CarbonType: Equatable {
    let size: Double
    let weight: Int
    /// A multiple of `size`, as Carbon publishes it.
    let lineHeight: Double
    /// In points (Carbon's px).
    let letterSpacing: Double
}

struct CarbonShadow: Equatable {
    let x: Double
    let y: Double
    let blur: Double
    let spread: Double
    let color: CarbonColor
}

protocol CarbonCited {
    var token: String { get }
    var source: String { get }
}

struct CarbonToken<Value>: CarbonCited {
    let token: String
    let source: String
    let value: Value
}

struct CarbonPalette {
    let background: CarbonToken<CarbonColor>
    let layer01: CarbonToken<CarbonColor>
    let layerHover01: CarbonToken<CarbonColor>
    let layerSelected01: CarbonToken<CarbonColor>
    let layerSelectedInverse: CarbonToken<CarbonColor>
    let linkPrimary: CarbonToken<CarbonColor>
    let iconBlock: CarbonToken<CarbonColor>
    let borderSubtle00: CarbonToken<CarbonColor>
    let borderSubtle01: CarbonToken<CarbonColor>
    let borderStrong01: CarbonToken<CarbonColor>
    let textPrimary: CarbonToken<CarbonColor>
    let textSecondary: CarbonToken<CarbonColor>
    let textPlaceholder: CarbonToken<CarbonColor>
    let iconPrimary: CarbonToken<CarbonColor>
    let iconSecondary: CarbonToken<CarbonColor>
    let field01: CarbonToken<CarbonColor>
    let backgroundHover: CarbonToken<CarbonColor>
    let backgroundActive: CarbonToken<CarbonColor>
    let highlight: CarbonToken<CarbonColor>
    let focus: CarbonToken<CarbonColor>
    let supportError: CarbonToken<CarbonColor>
    let textOnColor: CarbonToken<CarbonColor>
}

struct CarbonMetrics {
    let spacing01: CarbonToken<Double>
    let spacing02: CarbonToken<Double>
    let spacing03: CarbonToken<Double>
    let spacing05: CarbonToken<Double>
    let iconSize: CarbonToken<Double>
    let label01: CarbonToken<CarbonType>
    let helperText01: CarbonToken<CarbonType>
    let bodyCompact01: CarbonToken<CarbonType>
    let bodyCompact02: CarbonToken<CarbonType>
    let menuShadow: CarbonToken<CarbonShadow>
    let heightXs: CarbonToken<Double>
    let heightSm: CarbonToken<Double>
    let heightMd: CarbonToken<Double>
    let heightLg: CarbonToken<Double>
    let heightXl: CarbonToken<Double>
    let height2xl: CarbonToken<Double>
    let selectedTileBorderWidth: CarbonToken<Double>
    let searchBorderBottomWidth: CarbonToken<Double>
    let panelOutlineWidth: CarbonToken<Double>
    let panelCornerRadius: CarbonToken<Double>
    let tileGutter: CarbonToken<Double>
    let panelPadding: CarbonToken<Double>
    let titleLetterSpacing: CarbonToken<Double>
    let searchFocusOutlineWidth: CarbonToken<Double>
    let searchPadding: CarbonToken<Double>
    let searchBoldWeight: CarbonToken<Int>
}

/// Each value is the name of a template PDF in Resources, converted from the cited `@carbon/icons` SVG.
struct CarbonIcons {
    let viewOff: CarbonToken<String>
    let minimize: CarbonToken<String>
    let maximize: CarbonToken<String>
    let search: CarbonToken<String>
    let close: CarbonToken<String>
    let power: CarbonToken<String>
}

enum CarbonLook {
    private static let themes = "@carbon/themes@11.86.0 scss/generated/_themes.scss"
    private static let type = "@carbon/type@11.71.0 scss/_styles.scss + scss/_scale.scss"
    private static let styles = "@carbon/styles@1.120.0 scss/"
    private static let docs = "https://carbondesignsystem.com/building-blocks/"
    private static let spec = ".scratch/carbon-ui/spec.md"
    private static let iconsPackage = "@carbon/icons@11.92.0 svg/"

    static func palette(_ theme: CarbonTheme) -> CarbonPalette {
        switch theme {
            case .gray100: return gray100
            case .gray90: return gray90
        }
    }

    static let gray100 = CarbonPalette(
        background: color("$background", "$g100", .hex(0x161616)),
        layer01: color("$layer-01", "$g100", .hex(0x262626)),
        layerHover01: color("$layer-hover-01", "$g100", .hex(0x333333)),
        layerSelected01: color("$layer-selected-01", "$g100", .hex(0x393939)),
        layerSelectedInverse: color("$layer-selected-inverse", "$g100", .hex(0xf4f4f4)),
        // Gap #45: the selected row's border, Carbon Blue 40.
        linkPrimary: color("$link-primary", "$g100", .hex(0x78a9ff)),
        // Gaps #42 and #47: the block behind each app icon is the theme's `$background` (Gray 100 here).
        iconBlock: color("$background", "$g100", .hex(0x161616)),
        borderSubtle00: color("$border-subtle-00", "$g100", .hex(0x393939)),
        borderSubtle01: color("$border-subtle-01", "$g100", .hex(0x525252)),
        borderStrong01: color("$border-strong-01", "$g100", .hex(0x6f6f6f)),
        textPrimary: color("$text-primary", "$g100", .hex(0xf4f4f4)),
        textSecondary: color("$text-secondary", "$g100", .hex(0xc6c6c6)),
        textPlaceholder: color("$text-placeholder", "$g100", .rgba(244, 244, 244, 0.4)),
        iconPrimary: color("$icon-primary", "$g100", .hex(0xf4f4f4)),
        iconSecondary: color("$icon-secondary", "$g100", .hex(0xc6c6c6)),
        field01: color("$field-01", "$g100", .hex(0x262626)),
        backgroundHover: color("$background-hover", "$g100", .rgba(141, 141, 141, 0.16)),
        backgroundActive: color("$background-active", "$g100", .rgba(141, 141, 141, 0.4)),
        highlight: color("$highlight", "$g100", .hex(0x001d6c)),
        focus: color("$focus", "$g100", .hex(0xffffff)),
        supportError: color("$support-error", "$g100", .hex(0xfa4d56)),
        textOnColor: badgeText(.hex(0xffffff))
    )

    static let gray90 = CarbonPalette(
        background: color("$background", "$g90", .hex(0x262626)),
        layer01: color("$layer-01", "$g90", .hex(0x393939)),
        layerHover01: color("$layer-hover-01", "$g90", .hex(0x474747)),
        layerSelected01: color("$layer-selected-01", "$g90", .hex(0x525252)),
        layerSelectedInverse: color("$layer-selected-inverse", "$g90", .hex(0xf4f4f4)),
        // Gap #45: the selected row's border, Carbon Blue 40.
        linkPrimary: color("$link-primary", "$g90", .hex(0x78a9ff)),
        // Gaps #42 and #47: the block behind each app icon is the theme's `$background`.
        iconBlock: color("$background", "$g90", .hex(0x262626)),
        borderSubtle00: color("$border-subtle-00", "$g90", .hex(0x525252)),
        borderSubtle01: color("$border-subtle-01", "$g90", .hex(0x6f6f6f)),
        borderStrong01: color("$border-strong-01", "$g90", .hex(0x8d8d8d)),
        textPrimary: color("$text-primary", "$g90", .hex(0xf4f4f4)),
        textSecondary: color("$text-secondary", "$g90", .hex(0xc6c6c6)),
        textPlaceholder: color("$text-placeholder", "$g90", .rgba(244, 244, 244, 0.4)),
        iconPrimary: color("$icon-primary", "$g90", .hex(0xf4f4f4)),
        iconSecondary: color("$icon-secondary", "$g90", .hex(0xc6c6c6)),
        field01: color("$field-01", "$g90", .hex(0x393939)),
        backgroundHover: color("$background-hover", "$g90", .rgba(141, 141, 141, 0.16)),
        backgroundActive: color("$background-active", "$g90", .rgba(141, 141, 141, 0.4)),
        highlight: color("$highlight", "$g90", .hex(0x002d9c)),
        focus: color("$focus", "$g90", .hex(0xffffff)),
        supportError: color("$support-error", "$g90", .hex(0xff8389)),
        textOnColor: badgeText(.hex(0xffffff))
    )

    static let metrics = CarbonMetrics(
        spacing01: spacing("$spacing-01", 2),
        spacing02: spacing("$spacing-02", 4),
        spacing03: spacing("$spacing-03", 8),
        spacing05: spacing("$spacing-05", 16),
        iconSize: CarbonToken(token: "16px icon artboard", source: docs + "foundations/icons/guidelines/#sizing", value: 16),
        // Gap #21: Small/Medium/Large use these three styles.
        label01: typeToken("$label-01", CarbonType(size: 12, weight: 400, lineHeight: 1.33333, letterSpacing: 0.32)),
        // The badge indicator's type style. The map has no weight, so it inherits the body's 400.
        helperText01: typeToken("$helper-text-01", CarbonType(size: 12, weight: 400, lineHeight: 1.33333, letterSpacing: 0.32)),
        bodyCompact01: typeToken("$body-compact-01", CarbonType(size: 14, weight: 400, lineHeight: 1.28572, letterSpacing: 0.16)),
        bodyCompact02: typeToken("$body-compact-02", CarbonType(size: 16, weight: 400, lineHeight: 1.375, letterSpacing: 0)),
        // Gap #17: Carbon gives this shadow to menus, not to a panel. It has no token name of its own.
        menuShadow: CarbonToken(token: "menu box-shadow", source: docs + "core/components/menu/specifications/#color",
                                value: CarbonShadow(x: 0, y: 2, blur: 6, spread: 0, color: .rgba(0, 0, 0, 0.2))),
        heightXs: height("xs", 24),
        heightSm: height("sm", 32),
        heightMd: height("md", 40),
        heightLg: height("lg", 48),
        heightXl: height("xl", 64),
        height2xl: height("2xl", 80),
        // Gap #28: Carbon draws this border on a selected tile; the spec adds the `$layer-selected-01` background.
        selectedTileBorderWidth: CarbonToken(token: ".cds--tile--is-selected border", source: styles + "components/tile/_tile.scss", value: 1),
        searchBorderBottomWidth: CarbonToken(token: ".cds--search border-bottom", source: styles + "components/search/_search.scss", value: 1),
        // Gap #18: Carbon has no panel outline; 1px `$border-subtle-00` is the owner's choice.
        panelOutlineWidth: CarbonToken(token: "panel outline (deviation)", source: spec + " gap #43", value: 0),
        // Gap #16
        panelCornerRadius: CarbonToken(token: "panel corners (deviation)", source: spec + " gap #16", value: 0),
        // Gap #20: no Carbon spacing token is 1px.
        tileGutter: CarbonToken(token: "tile gutter (deviation)", source: spec + " gap #20", value: 1),
        // Gap #36: Carbon has no padding for a floating panel; rows run edge to edge, as in a Carbon menu.
        panelPadding: CarbonToken(token: "panel padding (deviation)", source: spec + " gap #36", value: 0),
        // Gap #44: SF Pro reads cramped at 12–16pt; the owner picked 0.5px by eye (Carbon's largest is 0.32px).
        titleLetterSpacing: CarbonToken(token: "switcher letter spacing (deviation)", source: spec + " gap #44", value: 0.5),
        // Carbon draws the search focus as `focus-outline('outline')`, 2px solid `$focus`.
        searchFocusOutlineWidth: CarbonToken(token: "focus-outline('outline')", source: styles + "utilities/_focus-outline.scss", value: 2),
        // Gap #36 again: Carbon gives no spacing around a search field inside a panel, so it sits flush like the rows.
        searchPadding: CarbonToken(token: "search field padding (deviation)", source: spec + " gap #36", value: 0),
        // The fallback when the selected row is filled with `$highlight`: matches turn SemiBold instead (gap #25).
        searchBoldWeight: CarbonToken(token: "SemiBold match (gap #25 fallback)", source: spec + " gap #25", value: 600)
    )

    static let icons = CarbonIcons(
        viewOff: icon("ViewOff", "view--off.svg", "carbon-view-offTemplate"),
        minimize: icon("Minimize", "minimize.svg", "carbon-minimizeTemplate"),
        maximize: icon("Maximize", "maximize.svg", "carbon-maximizeTemplate"),
        search: icon("Search", "search.svg", "carbon-searchTemplate"),
        // Carbon ships `Close` only on the 32px artboard; it is drawn at 16 like the others.
        close: icon("Close", "close.svg", "carbon-closeTemplate", artboard: 32),
        power: icon("Power", "power.svg", "carbon-powerTemplate")
    )

    private static func spacing(_ token: String, _ value: Double) -> CarbonToken<Double> {
        CarbonToken(token: token, source: docs + "foundations/spacing/overview/#spacing-scale", value: value)
    }

    private static func icon(_ token: String, _ file: String, _ resource: String, artboard: Int = 16) -> CarbonToken<String> {
        CarbonToken(token: token, source: iconsPackage + "\(artboard)/" + file, value: resource)
    }

    private static func color(_ token: String, _ themeMap: String, _ value: CarbonColor) -> CarbonToken<CarbonColor> {
        CarbonToken(token: token, source: themes + " " + themeMap, value: value)
    }

    private static func badgeText(_ value: CarbonColor) -> CarbonToken<CarbonColor> {
        CarbonToken(token: "$text-on-color", source: styles + "components/badge-indicator/_badge-indicator.scss", value: value)
    }

    private static func typeToken(_ token: String, _ value: CarbonType) -> CarbonToken<CarbonType> {
        CarbonToken(token: token, source: type, value: value)
    }

    private static func height(_ name: String, _ value: Double) -> CarbonToken<Double> {
        CarbonToken(token: "$layout-tokens " + name, source: styles + "utilities/_layout.scss", value: value)
    }
}

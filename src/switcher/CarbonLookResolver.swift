import Foundation

/// Turns a Carbon theme, switcher style, size and tile state into the values the views draw. The views
/// apply what this returns and decide nothing themselves. See `CarbonLookResolverSpecs.md`.
/// Nothing reads the macOS appearance or AltTab's Theme preference: the switcher is always dark.
/// `$focus` is never produced for tiles (gap #29); only the search field uses it.
enum CarbonSize: CaseIterable {
    case small
    case medium
    case large
}

enum CarbonTileState: CaseIterable {
    case resting
    case hovered
    case selected
}

struct CarbonTileLook: Equatable {
    let background: CarbonColor
    /// Drawn inside the tile, so it never touches a neighbour (gap #28). `nil` means no border.
    let border: CarbonColor?
    let borderWidth: Double
    let title: CarbonColor
    /// Status icons follow the title: secondary at rest, primary when selected.
    let icon: CarbonColor
    let font: CarbonType
    let padding: Double
}

/// Carbon's badge indicator, from `components/badge-indicator/_badge-indicator.scss`.
struct CarbonBadgeLook: Equatable {
    let background: CarbonColor
    let text: CarbonColor
    let font: CarbonType
    let paddingInline: Double
    let paddingBottom: Double
    let minSize: Double
    let maxHeight: Double
}

struct CarbonPanelLook: Equatable {
    let background: CarbonColor
    let outline: CarbonColor
    let outlineWidth: Double
    let cornerRadius: Double
    let shadow: CarbonShadow
}

/// Carbon's Search spec, from `components/search/_search.scss`. The type follows the Carbon size (not the
/// spec's body-compact-01), so the field reads like the rows.
struct CarbonSearchLook: Equatable {
    let background: CarbonColor
    let border: CarbonColor
    let borderWidth: Double
    let focusBorder: CarbonColor
    let focusBorderWidth: Double
    let text: CarbonColor
    let placeholder: CarbonColor
    let icon: CarbonColor
    let font: CarbonType
    let height: Double
    let padding: Double
}

/// How a matched run of letters is drawn. The title color is never changed, so `nil` leaves it as it is.
struct CarbonSearchMatchLook: Equatable {
    let background: CarbonColor?
    let foreground: CarbonColor?
    /// `nil` keeps the title's weight.
    let weight: Int?
}

enum CarbonLookResolver {
    /// Selection always wins over hover (gap #29).
    static func state(isSelected: Bool, isHovered: Bool) -> CarbonTileState {
        guard !isSelected else { return .selected }
        return isHovered ? .hovered : .resting
    }

    /// `style` is part of the input so a later style-specific rule has a seam; today every style resolves the same.
    static func tile(_ theme: CarbonTheme, _ style: AppearanceStylePreference, _ size: CarbonSize, _ state: CarbonTileState) -> CarbonTileLook {
        let palette = CarbonLook.palette(theme)
        let padding = CarbonLook.metrics.spacing05.value
        guard state == .selected else {
            let background = state == .hovered ? palette.layerHover01 : palette.layer01
            return CarbonTileLook(background: background.value, border: nil, borderWidth: 0, title: palette.textSecondary.value,
                                  icon: palette.iconSecondary.value, font: font(size), padding: padding)
        }
        return CarbonTileLook(background: palette.layerSelected01.value, border: palette.layerSelectedInverse.value,
                              borderWidth: CarbonLook.metrics.selectedTileBorderWidth.value, title: palette.textPrimary.value,
                              icon: palette.iconPrimary.value, font: font(size), padding: padding)
    }

    /// One status slot: a 16px icon (or the Space number in `$label-01`, which is 16px tall) plus a
    /// `$spacing-02` gap on its leading side, so icons never touch each other or the title.
    static func statusIconCell() -> CGSize {
        let metrics = CarbonLook.metrics
        return CGSize(width: metrics.iconSize.value + metrics.spacing02.value, height: metrics.iconSize.value)
    }

    static func badge(_ theme: CarbonTheme) -> CarbonBadgeLook {
        let palette = CarbonLook.palette(theme)
        let metrics = CarbonLook.metrics
        return CarbonBadgeLook(background: palette.supportError.value, text: palette.textOnColor.value, font: metrics.helperText01.value,
                               paddingInline: metrics.spacing02.value, paddingBottom: metrics.spacing01.value,
                               minSize: metrics.spacing03.value, maxHeight: metrics.spacing05.value)
    }

    /// The CSS box (border-box) for a badge whose text measures `textWidth`; 0 means no text, which is
    /// Carbon's dot. Width is rounded up to a whole point so the text never clips.
    static func badgeSize(_ look: CarbonBadgeLook, textWidth: Double) -> CGSize {
        let lineHeight = textWidth > 0 ? lineHeight(look.font) : 0
        let height = min(max(lineHeight + look.paddingBottom, look.minSize), look.maxHeight)
        let width = max(textWidth + look.paddingInline * 2, look.minSize).rounded(.up)
        return CGSize(width: width, height: height)
    }

    /// Takes `Appearance.resolvedSize`, which has already turned `Auto` into a concrete size; `.auto` still
    /// maps to `.large`, the size Upstream draws for it.
    static func size(_ size: AppearanceSizePreference) -> CarbonSize {
        switch size {
            case .small: return .small
            case .medium: return .medium
            case .large, .auto: return .large
        }
    }

    /// In points, rounded so a line box lands on whole points: Carbon publishes the multiple to five decimals,
    /// so 14 × 1.28572 is 18.00008, which rounding up would turn into 19.
    static func lineHeight(_ type: CarbonType) -> Double {
        (type.size * type.lineHeight).rounded()
    }

    static func font(_ size: CarbonSize) -> CarbonType {
        switch size {
            case .small: return CarbonLook.metrics.label01.value
            case .medium: return CarbonLook.metrics.bodyCompact01.value
            case .large: return CarbonLook.metrics.bodyCompact02.value
        }
    }

    /// `md` (40) is Carbon's default Search size and is closest to AltTab's own bar (28 on macOS 13-15, 36 on 26).
    static func search(_ theme: CarbonTheme, _ size: CarbonSize) -> CarbonSearchLook {
        let palette = CarbonLook.palette(theme)
        let metrics = CarbonLook.metrics
        return CarbonSearchLook(background: palette.field01.value, border: palette.borderStrong01.value,
                                borderWidth: metrics.searchBorderBottomWidth.value, focusBorder: palette.focus.value,
                                focusBorderWidth: metrics.searchFocusOutlineWidth.value, text: palette.textPrimary.value,
                                placeholder: palette.textPlaceholder.value, icon: palette.iconSecondary.value, font: font(size),
                                height: metrics.heightMd.value, padding: metrics.searchPadding.value)
    }

    /// `selectedRowUsesHighlight` is for when the selected row is itself filled with `$highlight` (owner decision
    /// pending at ticket 09): a `$highlight` chip would vanish there, so that row's matches are SemiBold instead.
    static func searchMatch(_ theme: CarbonTheme, isSelected: Bool, selectedRowUsesHighlight: Bool = false) -> CarbonSearchMatchLook {
        let palette = CarbonLook.palette(theme)
        guard isSelected && selectedRowUsesHighlight else {
            return CarbonSearchMatchLook(background: palette.highlight.value, foreground: nil, weight: nil)
        }
        return CarbonSearchMatchLook(background: nil, foreground: palette.textPrimary.value, weight: CarbonLook.metrics.searchBoldWeight.value)
    }

    static func panel(_ theme: CarbonTheme) -> CarbonPanelLook {
        let palette = CarbonLook.palette(theme)
        let metrics = CarbonLook.metrics
        return CarbonPanelLook(background: palette.background.value, outline: palette.borderSubtle00.value,
                               outlineWidth: metrics.panelOutlineWidth.value, cornerRadius: metrics.panelCornerRadius.value,
                               shadow: metrics.menuShadow.value)
    }
}

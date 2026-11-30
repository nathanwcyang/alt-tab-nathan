import Foundation

/// Turns a Carbon theme, switcher style, size and tile state into the values the views draw. The views
/// apply what this returns and decide nothing themselves. See `CarbonLookResolverSpecs.md`.
/// Nothing reads the macOS appearance or AltTab's Theme preference: the switcher is always dark.
/// `$focus` is never produced (gap #29).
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
    let font: CarbonType
    let padding: Double
}

struct CarbonPanelLook: Equatable {
    let background: CarbonColor
    let outline: CarbonColor
    let outlineWidth: Double
    let cornerRadius: Double
    let shadow: CarbonShadow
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
            return CarbonTileLook(background: background.value, border: nil, borderWidth: 0,
                                  title: palette.textSecondary.value, font: font(size), padding: padding)
        }
        return CarbonTileLook(background: palette.layerSelected01.value, border: palette.layerSelectedInverse.value,
                              borderWidth: CarbonLook.metrics.selectedTileBorderWidth.value,
                              title: palette.textPrimary.value, font: font(size), padding: padding)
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

    static func panel(_ theme: CarbonTheme) -> CarbonPanelLook {
        let palette = CarbonLook.palette(theme)
        let metrics = CarbonLook.metrics
        return CarbonPanelLook(background: palette.background.value, outline: palette.borderSubtle00.value,
                               outlineWidth: metrics.panelOutlineWidth.value, cornerRadius: metrics.panelCornerRadius.value,
                               shadow: metrics.menuShadow.value)
    }
}

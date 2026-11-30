import Cocoa

/// AppKit glue that applies `CarbonLookResolver` to the switcher. Upstream's files only call in here, so an
/// Upstream Sync conflicts in a few lines. Only the Titles style is Carbon so far: for every other style these
/// calls change nothing and the switcher draws as Upstream. See `TilesPanelBackgroundViewSpecs.md`.
/// TEMPORARY (remove in ticket 12): the stored "Carbon theme" choice behind the Appearance tab's comparison picker.
/// Plain English labels on purpose: the picker is deleted soon, so it isn't worth translating.
enum CarbonThemePreference: CaseIterable, MacroPreference {
    case gray100
    case gray90

    var theme: CarbonTheme { self == .gray100 ? .gray100 : .gray90 }

    var localizedString: LocalizedString { self == .gray100 ? "Gray 100" : "Gray 90" }
}

enum CarbonSwitcher {
    /// The one place the Carbon theme is chosen. Computed, so a flip in Settings shows the next time the switcher opens.
    static var theme: CarbonTheme { CachedUserDefaults.macroPref("carbonTheme", CarbonThemePreference.allCases).theme }

    static var isActive: Bool { Preferences.effectiveAppearanceStyle(SwitcherSession.activeShortcutIndex) == .titles }

    static var tileGutter: CGFloat? { isActive ? CGFloat(CarbonLook.metrics.tileGutter.value) : nil }

    /// The title's line box; `nil` leaves Upstream's measured line height.
    static var lineHeight: CGFloat? { isActive ? CGFloat(CarbonLookResolver.lineHeight(type)) : nil }

    private static var size: CarbonSize { CarbonLookResolver.size(Appearance.resolvedSize) }
    private static var type: CarbonType { CarbonLookResolver.font(size) }

    /// Runs after Upstream has set its own values for the current style and size, and overrides them.
    static func applyToAppearance() {
        guard isActive else { return }
        Appearance.fontHeight = CGFloat(type.size)
        Appearance.font = font(size: Appearance.fontHeight, cssWeight: type.weight)
        Appearance.edgeInsetsSize = CGFloat(tileLook(.resting).padding)
        // Rows start just inside the panel outline, so the outline never covers the selected row's border (gap #36).
        Appearance.windowPadding = CGFloat(CarbonLook.metrics.panelPadding.value + CarbonLook.metrics.panelOutlineWidth.value)
        Appearance.imagesShadowColor = nil
        Appearance.enablePanelShadow = false
    }

    /// Runs on every layout. Outside Carbon it clears what Carbon set, because tiles are reused across styles.
    static func paint(_ tile: TileView) {
        let look = isActive ? tileLook(state(tile)) : nil
        tile.layer!.backgroundColor = look?.background.cgColor
        // CALayer draws its border inside its bounds, so the selected border never reaches a neighbour (gap #28).
        tile.layer!.borderColor = look?.border?.cgColor
        tile.layer!.borderWidth = CGFloat(look?.borderWidth ?? 0)
        if (tile.appIcon.shadowOpacity == 0) != (Appearance.imagesShadowColor == nil) { tile.applyShadows() }
    }

    /// The selection or hover moved to or from `tile`: its background, border and title color follow.
    static func repaint(_ tile: TileView) {
        paint(tile)
        tile.applySearchHighlight()
    }

    static func titleAttributes(_ tile: TileView, _ attributes: [NSAttributedString.Key: Any]) -> [NSAttributedString.Key: Any] {
        guard isActive, let lineHeight, let paragraphStyle = attributes[.paragraphStyle] as? NSMutableParagraphStyle else { return attributes }
        let look = tileLook(state(tile))
        paragraphStyle.minimumLineHeight = lineHeight
        paragraphStyle.maximumLineHeight = lineHeight
        var result = attributes
        result[.foregroundColor] = look.title.nsColor
        result[.kern] = look.font.letterSpacing
        // TextKit sets the baseline at lineHeight + descender, at the bottom of the line box; CSS centres the
        // glyphs in it. Lifting by the half-leading lands on CSS's baseline (measured on macOS 26 at 12/14/16pt).
        result[.baselineOffset] = (lineHeight - (Appearance.font.ascender - Appearance.font.descender)) / 2
        return result
    }

    private static func tileLook(_ state: CarbonTileState) -> CarbonTileLook {
        CarbonLookResolver.tile(theme, .titles, size, state)
    }

    private static func state(_ tile: TileView) -> CarbonTileState {
        guard let index = tile.indexInRecycledViews else { return .resting }
        let session = SwitcherSession.current
        return CarbonLookResolver.state(isSelected: index == (session?.selectedIndex ?? 0), isHovered: index == session?.hoveredIndex)
    }

    /// IBM Plex Sans is bundled in Resources and registered through Info.plist's ATSApplicationFontsPath.
    /// Scripts it lacks (CJK, Arabic) use macOS's automatic glyph fallback. If it fails to load, the system font is used.
    static func font(size: CGFloat, cssWeight: Int) -> NSFont {
        let semiBold = cssWeight >= 600
        return NSFont(name: semiBold ? "IBMPlexSans-SmBld" : "IBMPlexSans", size: size)
            ?? NSFont.systemFont(ofSize: size, weight: semiBold ? .semibold : .regular)
    }
}

/// The Carbon panel: a clear container whose `hostView` is the solid panel, inset by `shadowMargin` so the
/// window has room to draw Carbon's menu shadow. The window's own shadow is off for this style.
final class CarbonPanelView: NSView, EffectView {
    let hostView: NSView = CarbonPanelSurface()

    /// The shadow's reach past the panel on its longest side, on every side so the panel stays centred.
    static func shadowMargin(_ view: EffectView) -> CGFloat {
        guard view is CarbonPanelView else { return 0 }
        let shadow = CarbonLookResolver.panel(CarbonSwitcher.theme).shadow
        return CGFloat(shadow.blur + shadow.spread + max(abs(shadow.x), abs(shadow.y))).rounded(.up)
    }

    convenience init() {
        self.init(frame: .zero)
        wantsLayer = true
        hostView.wantsLayer = true
        addSubview(hostView)
        updateAppearance()
    }

    func updateAppearance(cornerRadius _: CGFloat) {
        let look = CarbonLookResolver.panel(CarbonSwitcher.theme)
        let layer = hostView.layer!
        layer.backgroundColor = look.background.cgColor
        layer.borderColor = look.outline.cgColor
        layer.borderWidth = CGFloat(look.outlineWidth)
        layer.cornerRadius = CGFloat(look.cornerRadius)
        layer.shadowColor = look.shadow.color.cgColor
        layer.shadowOpacity = 1
        // macOS layers are y-up, so CSS's downward offset is negative here
        layer.shadowOffset = CGSize(width: look.shadow.x, height: -look.shadow.y)
        // CALayer's shadowRadius is half of a CSS blur radius (CSS blurs with a standard deviation of blur / 2)
        layer.shadowRadius = CGFloat(look.shadow.blur / 2)
    }
}

/// A `shadowPath` spares CoreAnimation an offscreen pass to find the shadow's shape on every frame.
private final class CarbonPanelSurface: NSView {
    override func setFrameSize(_ newSize: NSSize) {
        super.setFrameSize(newSize)
        let spread = CGFloat(CarbonLookResolver.panel(CarbonSwitcher.theme).shadow.spread)
        layer?.shadowPath = CGPath(rect: bounds.insetBy(dx: -spread, dy: -spread), transform: nil)
    }
}

extension CarbonColor {
    /// Carbon's hex values are sRGB.
    var nsColor: NSColor { NSColor(srgbRed: r, green: g, blue: b, alpha: a) }
    var cgColor: CGColor { nsColor.cgColor }
}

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
        // Rows run to the panel edge (gaps #36, #43). The tile grid also puts its gutter on the outer edges, so the
        // padding is pulled in by one gutter: the 1px gaps then show only between rows.
        let metrics = CarbonLook.metrics
        Appearance.windowPadding = CGFloat(metrics.panelPadding.value + metrics.panelOutlineWidth.value - metrics.tileGutter.value)
        Appearance.imagesShadowColor = nil
        Appearance.enablePanelShadow = false
    }

    /// Runs on every layout. Outside Carbon it clears what Carbon set, because tiles are reused across styles.
    static func paint(_ tile: TileView) {
        let look = isActive ? tileLook(state(tile)) : nil
        tile.layer!.backgroundColor = look?.background.cgColor
        tile.layer!.borderWidth = 0
        paintIconBlock(tile, look != nil)
        paintSelectionBorder(tile, look)
        if (tile.appIcon.shadowOpacity == 0) != (Appearance.imagesShadowColor == nil) { tile.applyShadows() }
    }

    /// The selection or hover moved to or from `tile`: its background, border and title color follow.
    static func repaint(_ tile: TileView) {
        paint(tile)
        tile.applySearchHighlight()
        tile.statusIcons.needsDisplay = true
    }

    static func titleAttributes(_ tile: TileView, _ attributes: [NSAttributedString.Key: Any]) -> [NSAttributedString.Key: Any] {
        guard isActive, let lineHeight, let paragraphStyle = attributes[.paragraphStyle] as? NSMutableParagraphStyle else { return attributes }
        let look = tileLook(state(tile))
        paragraphStyle.minimumLineHeight = lineHeight
        paragraphStyle.maximumLineHeight = lineHeight
        var result = attributes
        result[.foregroundColor] = look.title.nsColor
        result[.kern] = kern
        result[.baselineOffset] = baselineOffset(Appearance.font, lineHeight)
        return result
    }

    /// TextKit sets the baseline at lineHeight + descender, at the bottom of the line box; CSS centres the
    /// glyphs in it. Lifting by the half-leading lands on CSS's baseline (measured on macOS 26 at 12/14/16pt).
    private static func baselineOffset(_ font: NSFont, _ lineHeight: CGFloat) -> CGFloat {
        (lineHeight - (font.ascender - font.descender)) / 2
    }

    /// A centred, single-line box of the type's Carbon line height, for text outside the title.
    static func textAttributes(_ type: CarbonType, _ color: CarbonColor) -> [NSAttributedString.Key: Any] {
        let font = font(size: CGFloat(type.size), cssWeight: type.weight)
        let lineHeight = CGFloat(CarbonLookResolver.lineHeight(type))
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        paragraphStyle.minimumLineHeight = lineHeight
        paragraphStyle.maximumLineHeight = lineHeight
        return [.font: font, .foregroundColor: color.nsColor, .kern: kern, .paragraphStyle: paragraphStyle,
                .baselineOffset: baselineOffset(font, lineHeight)]
    }

    // MARK: - Status icons

    /// Replaces Upstream's glyph cell, which is sized from the title font; `nil` keeps Upstream's.
    static var statusIconCell: NSSize? { isActive ? CarbonLookResolver.statusIconCell() : nil }

    /// In Carbon the Space slot holds the plain number; Upstream's circled-number glyph otherwise.
    static func spaceSymbol(_ number: Int) -> String? { isActive ? String(number) : nil }

    /// Draws the Carbon version of one status slot. Returns false for a symbol Carbon has no icon for (the
    /// "every Space" star), which Upstream then draws.
    static func drawStatusIcon(_ symbol: String, _ cell: NSRect, _ view: StatusIconsView) -> Bool {
        guard isActive, let tile = view.superview as? TileView else { return false }
        let look = tileLook(state(tile))
        let side = CGFloat(CarbonLook.metrics.iconSize.value)
        // The cell's `$spacing-02` gap sits on its leading side, towards the title.
        let isLTR = App.shared.userInterfaceLayoutDirection == .leftToRight
        let rect = NSRect(x: isLTR ? cell.maxX - side : cell.minX, y: cell.minY, width: side, height: side)
        if let icon = statusIcon(symbol) {
            tinted(icon, look.icon).draw(in: rect, from: .zero, operation: .sourceOver, fraction: 1, respectFlipped: true, hints: nil)
            return true
        }
        if symbol == Symbols.circledStar.rawValue {
            // Gap #38: Carbon has no "every Space" icon, so Upstream's star glyph stays, in the Carbon icon color.
            guard let font = NSFont(name: "SF Pro Text", size: (Appearance.fontHeight * 0.85).rounded()) else { return false }
            let star = NSAttributedString(string: symbol, attributes: [.font: font, .foregroundColor: look.icon.nsColor])
            let size = star.size()
            star.draw(at: NSPoint(x: rect.midX - size.width / 2, y: rect.midY - size.height / 2))
            return true
        }
        guard Int(symbol) != nil else { return false }
        NSAttributedString(string: symbol, attributes: textAttributes(CarbonLook.metrics.label01.value, look.title)).draw(in: rect)
        return true
    }

    private static func statusIcon(_ symbol: String) -> String? {
        let icons = CarbonLook.icons
        switch symbol {
            case Symbols.circledSlashSign.rawValue: return icons.viewOff.value
            case Symbols.circledMinusSign.rawValue: return icons.minimize.value
            case Symbols.circledPlusSign.rawValue: return icons.maximize.value
            default: return nil
        }
    }

    private static var tintedIcons = [String: NSImage]()

    /// The PDF stays vector: the drawing handler re-renders at each backing scale, so icons are sharp on any display.
    static func tinted(_ name: String, _ color: CarbonColor) -> NSImage {
        let key = "\(name) \(color)"
        if let cached = tintedIcons[key] { return cached }
        let template = NSImage(named: name)!
        let image = NSImage(size: template.size, flipped: false) { rect in
            template.draw(in: rect)
            color.nsColor.set()
            rect.fill(using: .sourceAtop)
            return true
        }
        tintedIcons[key] = image
        return image
    }

    // MARK: - Dock badge

    /// Carbon's badge in Titles, Upstream's elsewhere. `badgeSize` keeps Upstream's rebuild-on-icon-size check working.
    static func dockBadge() -> TileFontIconView {
        let badgeSize = TileFontIconView.badgeBaseSize(forIconSize: TileView.iconSize().width)
        return isActive ? CarbonBadgeView(badgeSize: badgeSize) : TileFontIconView(badgeSize: badgeSize)
    }

    /// Tiles are reused across styles, so the badge is rebuilt when the style moves in or out of Carbon.
    static func isStale(_ badge: TileFontIconView) -> Bool { (badge is CarbonBadgeView) != isActive }

    // MARK: - Search

    /// Gap #25: matches use `$highlight`. Ticket 09 sets this to true if the selected row becomes a `$highlight` fill.
    private static let selectedRowUsesHighlight = false

    static var searchLook: CarbonSearchLook? { isActive ? CarbonLookResolver.search(theme, size) : nil }

    /// The field fills the panel's width like the rows, with no gap above or below it (gap #36). `nil` keeps Upstream's.
    static var searchPadding: CGFloat? { searchLook.map { CGFloat($0.padding) } }

    static var searchHeight: CGFloat? { searchLook.map { CGFloat($0.height) } }

    static func searchWidth(_ panelWidth: CGFloat) -> CGFloat? { isActive ? panelWidth : nil }

    /// The app-icon halo behind a matched app name.
    static var searchHighlightColor: NSColor? { isActive ? CarbonLook.palette(theme).highlight.value.nsColor : nil }

    /// Marks one matched run of a title. Returns false outside Carbon, for Upstream to mark it. The title color stays.
    static func markSearchMatch(_ attributed: NSMutableAttributedString, _ range: NSRange, _ tile: TileView) -> Bool {
        guard isActive else { return false }
        let match = CarbonLookResolver.searchMatch(theme, isSelected: state(tile) == .selected, selectedRowUsesHighlight: selectedRowUsesHighlight)
        match.background.map { attributed.addAttribute(TileTitleView.searchHighlightBackgroundKey, value: $0.nsColor, range: range) }
        match.foreground.map { attributed.addAttribute(.foregroundColor, value: $0.nsColor, range: range) }
        match.weight.map { attributed.addAttribute(.font, value: font(size: Appearance.fontHeight, cssWeight: $0), range: range) }
        return true
    }

    private static func tileLook(_ state: CarbonTileState) -> CarbonTileLook {
        CarbonLookResolver.tile(theme, .titles, size, state)
    }

    private static func state(_ tile: TileView) -> CarbonTileState {
        guard let index = tile.indexInRecycledViews else { return .resting }
        let session = SwitcherSession.current
        return CarbonLookResolver.state(isSelected: index == (session?.selectedIndex ?? 0), isHovered: index == session?.hoveredIndex)
    }

    /// Gap #40: the system font (SF Pro, which picks Text or Display by size) instead of Carbon's IBM Plex Sans, at
    /// Carbon's sizes and line heights.
    static func font(size: CGFloat, cssWeight: Int) -> NSFont {
        NSFont.systemFont(ofSize: size, weight: cssWeight >= 600 ? .semibold : .regular)
    }

    /// Gap #44: SF Pro reads cramped at these sizes, so every size gets the owner's 0.5px letter spacing.
    static var kern: Double { CarbonLook.metrics.titleLetterSpacing.value }

    /// Gap #41: the icon block keeps the tile's 16px (`$spacing-05`) around the icon, then 16px more to the title,
    /// as Carbon's Contained List spaces a row's icon. `nil` keeps Upstream's 2pt.
    static var iconLabelGap: CGFloat? { isActive ? CGFloat(CarbonLook.metrics.spacing05.value * 2) : nil }

    // MARK: - Selected border (gap #46)

    private static let selectionBorderName = "carbonSelectionBorder"

    /// The selected row's border is drawn 1px past the row, over the gutter to each neighbouring row, so the blue
    /// line takes the place of the dark gutter line. At the list's first and last rows it stays inside the row,
    /// since there is no gutter there to cover. It sits above the icon block and the icon.
    private static func paintSelectionBorder(_ tile: TileView, _ look: CarbonTileLook?) {
        let existing = tile.layer!.sublayers?.first { $0.name == selectionBorderName }
        guard let look, let color = look.border, let document = tile.superview else { existing?.removeFromSuperlayer(); return }
        let border = existing ?? { let layer = CALayer(); layer.name = selectionBorderName; layer.zPosition = 1; tile.layer!.addSublayer(layer); return layer }()
        let gutter = CGFloat(CarbonLook.metrics.tileGutter.value)
        let grown = tile.frame.insetBy(dx: 0, dy: -gutter).intersection(document.bounds.insetBy(dx: 0, dy: gutter))
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        border.borderColor = color.cgColor
        border.borderWidth = CGFloat(look.borderWidth)
        border.frame = tile.convert(grown.isNull ? tile.frame : grown, from: document)
        CATransaction.commit()
    }

    // MARK: - Icon block (gap #42)

    private static let iconBlockName = "carbonIconBlock"

    /// Gap #42: a solid column behind the app icon, flush with the tile's leading edge and the full height of the
    /// row, with the tile's padding on each side of the icon. CALayer composites its border above sublayers, so the
    /// selected border still runs over the block.
    private static func paintIconBlock(_ tile: TileView, _ isCarbon: Bool) {
        let existing = tile.layer!.sublayers?.first { $0.name == iconBlockName }
        guard isCarbon else { existing?.removeFromSuperlayer(); return }
        let block = existing ?? { let layer = CALayer(); layer.name = iconBlockName; tile.layer!.insertSublayer(layer, at: 0); return layer }()
        let padding = CGFloat(CarbonLook.metrics.spacing05.value)
        let width = tile.appIcon.frame.width + padding * 2
        let isLTR = App.shared.userInterfaceLayoutDirection == .leftToRight
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        block.backgroundColor = CarbonLook.palette(theme).iconBlock.value.cgColor
        block.frame = NSRect(x: isLTR ? 0 : tile.bounds.width - width, y: 0, width: width, height: tile.bounds.height)
        CATransaction.commit()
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

/// Carbon's badge indicator with number, anchored to the top-right of its frame like Upstream's badge.
/// More than 4 characters becomes Carbon's 8px dot (Upstream draws an empty badge there).
final class CarbonBadgeView: TileFontIconView {
    init(badgeSize: CGFloat) {
        super.init(rendering: .badge, initialText: "0", size: badgeSize, symbolColor: .clear, badgeFillColor: .clear, badgeTextColor: .clear)
        let widest = Self.size(Self.string("8888"))
        frame.size = NSSize(width: widest.width, height: widest.height)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func draw(_ dirtyRect: NSRect) {
        let string = Self.string(text)
        let size = Self.size(string)
        let rect = NSRect(x: frame.width - size.width, y: frame.height - size.height, width: size.width, height: size.height)
        Self.look.background.nsColor.setFill()
        NSBezierPath(roundedRect: rect, xRadius: min(size.width, size.height) / 2, yRadius: min(size.width, size.height) / 2).fill()
        guard !text.isEmpty else { return }
        // The text's line box starts at the top: Carbon's padding is only at the bottom, and the max height clips it.
        let lineHeight = CGFloat(CarbonLookResolver.lineHeight(Self.look.font))
        string.draw(in: NSRect(x: rect.minX, y: rect.maxY - lineHeight, width: rect.width, height: lineHeight))
    }

    private static var look: CarbonBadgeLook { CarbonLookResolver.badge(CarbonSwitcher.theme) }

    private static func string(_ text: String) -> NSAttributedString {
        NSAttributedString(string: text, attributes: CarbonSwitcher.textAttributes(look.font, look.text))
    }

    private static func size(_ string: NSAttributedString) -> CGSize {
        CarbonLookResolver.badgeSize(look, textWidth: string.length == 0 ? 0 : string.size().width)
    }
}

extension CarbonColor {
    /// Carbon's hex values are sRGB.
    var nsColor: NSColor { NSColor(srgbRed: r, green: g, blue: b, alpha: a) }
    var cgColor: CGColor { nsColor.cgColor }
}

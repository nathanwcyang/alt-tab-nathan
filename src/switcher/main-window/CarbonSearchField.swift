import Cocoa

/// The switcher's search field. Outside the Titles style it is exactly Upstream's `NSSearchField`; in Titles
/// `apply(_:)` restyles it to Carbon's Search spec, and `restoreUpstream()` undoes that when the style moves
/// away, because the one field is reused across styles. See `TilesPanelBackgroundViewSpecs.md`.
final class SwitcherSearchField: NSSearchField {
    private var carbon: CarbonSearchLook?
    private var upstreamFont: NSFont?
    private var upstreamTextColor: NSColor?
    private var upstreamSearchIcon: NSImage?

    override init(frame: NSRect) {
        super.init(frame: frame)
        upstreamFont = font
        upstreamTextColor = textColor
        upstreamSearchIcon = searchIcon.image
    }

    override class var cellClass: AnyClass? { get { SwitcherSearchCell.self } set {} }

    private var searchIcon: NSButtonCell { (cell as! SwitcherSearchCell).searchButtonCell! }

    required init?(coder: NSCoder) { fatalError() }

    /// Called on every layout; a no-op unless the style or theme changed since the last call.
    func applyLook() {
        let look = CarbonSwitcher.searchLook
        guard look != carbon else { return }
        look.map(apply) ?? restoreUpstream()
        carbon = look
        (cell as! SwitcherSearchCell).carbon = look
        needsDisplay = true
    }

    func apply(_ look: CarbonSearchLook) {
        isBezeled = false
        isBordered = false
        drawsBackground = true
        focusRingType = .none
        backgroundColor = look.background.nsColor
        textColor = look.text.nsColor
        let font = CarbonSwitcher.font(size: CGFloat(look.font.size), cssWeight: look.font.weight)
        self.font = font
        let placeholder: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: look.placeholder.nsColor, .kern: look.font.letterSpacing]
        placeholderAttributedString = NSAttributedString(string: NSLocalizedString("Search", comment: ""), attributes: placeholder)
        searchIcon.image = CarbonSwitcher.tinted(CarbonLook.icons.search.value, look.icon)
    }

    private func restoreUpstream() {
        drawsBackground = false
        isBezeled = true
        focusRingType = .default
        textColor = upstreamTextColor
        font = upstreamFont
        searchIcon.image = upstreamSearchIcon
        applySearchStyle()
    }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        guard let look = carbon else { return }
        look.border.nsColor.setFill()
        NSRect(x: 0, y: isFlipped ? bounds.height - CGFloat(look.borderWidth) : 0, width: bounds.width, height: CGFloat(look.borderWidth)).fill()
        guard currentEditor() != nil else { return }
        let width = CGFloat(look.focusBorderWidth)
        let outline = NSBezierPath(rect: bounds.insetBy(dx: width / 2, dy: width / 2))
        outline.lineWidth = width
        look.focusBorder.nsColor.setStroke()
        outline.stroke()
    }

    // The field editor, not the field, is first responder while typing, so the border follows its begin and end.
    override func becomeFirstResponder() -> Bool {
        needsDisplay = true
        return super.becomeFirstResponder()
    }

    override func textDidEndEditing(_ notification: Notification) {
        super.textDidEndEditing(notification)
        needsDisplay = true
    }
}

/// Lays the field out as Carbon's Search does (`components/search/_search.scss`): the input has `0 height` of
/// inline padding, so the 16px icon and the clear button each sit centred in a square as wide as the field is
/// tall, and the one-line text is centred between them. Left-to-right only, like the spec's CSS offsets.
final class SwitcherSearchCell: NSSearchFieldCell {
    var carbon: CarbonSearchLook?

    private var iconSide: CGFloat { CGFloat(CarbonLook.metrics.iconSize.value) }

    private func square(_ x: CGFloat, _ bounds: NSRect) -> NSRect {
        NSRect(x: x + (bounds.height - iconSide) / 2, y: bounds.midY - iconSide / 2, width: iconSide, height: iconSide)
    }

    override func searchButtonRect(forBounds rect: NSRect) -> NSRect {
        carbon == nil ? super.searchButtonRect(forBounds: rect) : square(rect.minX, rect)
    }

    override func cancelButtonRect(forBounds rect: NSRect) -> NSRect {
        carbon == nil ? super.cancelButtonRect(forBounds: rect) : square(rect.maxX - rect.height, rect)
    }

    override func searchTextRect(forBounds rect: NSRect) -> NSRect {
        guard let carbon else { return super.searchTextRect(forBounds: rect) }
        let height = CGFloat(CarbonLookResolver.lineHeight(carbon.font))
        return NSRect(x: rect.minX + rect.height, y: rect.midY - height / 2, width: rect.width - rect.height * 2, height: height)
    }

    // The field editor is placed from the frame it is given, so it gets the text rect too.
    override func edit(withFrame rect: NSRect, in controlView: NSView, editor: NSText, delegate: Any?, event: NSEvent?) {
        super.edit(withFrame: textFrame(rect), in: controlView, editor: editor, delegate: delegate, event: event)
    }

    override func select(withFrame rect: NSRect, in controlView: NSView, editor: NSText, delegate: Any?, start: Int, length: Int) {
        super.select(withFrame: textFrame(rect), in: controlView, editor: editor, delegate: delegate, start: start, length: length)
    }

    private func textFrame(_ rect: NSRect) -> NSRect { carbon == nil ? rect : searchTextRect(forBounds: rect) }
}

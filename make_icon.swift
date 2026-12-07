// Draws the app icon into an .iconset folder: swift make_icon.swift <out.iconset>
import AppKit
let out = CommandLine.arguments[1]
try? FileManager.default.createDirectory(atPath: out, withIntermediateDirectories: true)
func draw(_ px: Int) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8, samplesPerPixel: 4,
                               hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let s = CGFloat(px) / 1024
    let bg = NSBezierPath(roundedRect: NSRect(x: 100*s, y: 100*s, width: 824*s, height: 824*s), xRadius: 185*s, yRadius: 185*s)
    NSGradient(starting: NSColor(red: 0.16, green: 0.30, blue: 0.62, alpha: 1), ending: NSColor(red: 0.08, green: 0.14, blue: 0.34, alpha: 1))!.draw(in: bg, angle: -90)
    // page
    let page = NSBezierPath(roundedRect: NSRect(x: 290*s, y: 210*s, width: 444*s, height: 580*s), xRadius: 24*s, yRadius: 24*s)
    NSGraphicsContext.current?.saveGraphicsState()
    let sh = NSShadow(); sh.shadowBlurRadius = 30*s; sh.shadowOffset = NSSize(width: 0, height: -10*s); sh.shadowColor = NSColor(white: 0, alpha: 0.45); sh.set()
    NSColor(white: 0.98, alpha: 1).setFill(); page.fill()
    NSGraphicsContext.current?.restoreGraphicsState()
    NSColor(white: 0.78, alpha: 1).setFill()
    for i in 0..<7 { NSBezierPath(roundedRect: NSRect(x: 340*s, y: (300 + CGFloat(i)*42)*s, width: (i == 0 ? 220 : 344)*s, height: 16*s), xRadius: 8*s, yRadius: 8*s).fill() }
    let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 120*s, weight: .heavy), .foregroundColor: NSColor(red: 0.12, green: 0.22, blue: 0.5, alpha: 1)]
    let t = NSAttributedString(string: "DjVu", attributes: attrs)
    let ts = t.size()
    t.draw(at: NSPoint(x: 512*s - ts.width/2, y: 620*s))
    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}
for base in [16, 32, 128, 256, 512] {
    try! draw(base).write(to: URL(fileURLWithPath: "\(out)/icon_\(base)x\(base).png"))
    try! draw(base*2).write(to: URL(fileURLWithPath: "\(out)/icon_\(base)x\(base)@2x.png"))
}

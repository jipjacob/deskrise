// Draws the DeskRise app icon (a desk with an arrow up) into an asset catalog icon set.
// Usage: swift scripts/make-icon.swift DeskRise/Assets.xcassets/AppIcon.appiconset
import AppKit

let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
try FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)

func draw(size: CGFloat) -> Data {
    let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: Int(size), pixelsHigh: Int(size), bitsPerSample: 8,
        samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0,
        bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let s = size / 1024

    // Rounded square with the standard macOS icon margin.
    let tile = NSRect(x: 100 * s, y: 100 * s, width: 824 * s, height: 824 * s)
    let background = NSBezierPath(roundedRect: tile, xRadius: 185 * s, yRadius: 185 * s)
    NSGradient(
        starting: NSColor(calibratedRed: 0.16, green: 0.62, blue: 0.56, alpha: 1),
        ending: NSColor(calibratedRed: 0.09, green: 0.35, blue: 0.47, alpha: 1)
    )!.draw(in: background, angle: -90)

    NSColor.white.setFill()
    // Desk top
    NSBezierPath(roundedRect: NSRect(x: 250 * s, y: 450 * s, width: 524 * s, height: 56 * s),
                 xRadius: 28 * s, yRadius: 28 * s).fill()
    // Legs
    for x in [330, 650] as [CGFloat] {
        NSBezierPath(roundedRect: NSRect(x: x * s, y: 230 * s, width: 44 * s, height: 230 * s),
                     xRadius: 12 * s, yRadius: 12 * s).fill()
    }
    // Feet
    for x in [280, 600] as [CGFloat] {
        NSBezierPath(roundedRect: NSRect(x: x * s, y: 220 * s, width: 144 * s, height: 36 * s),
                     xRadius: 18 * s, yRadius: 18 * s).fill()
    }
    // Arrow up above the desk
    let arrow = NSBezierPath()
    arrow.move(to: NSPoint(x: 512 * s, y: 830 * s))
    arrow.line(to: NSPoint(x: 640 * s, y: 690 * s))
    arrow.line(to: NSPoint(x: 557 * s, y: 690 * s))
    arrow.line(to: NSPoint(x: 557 * s, y: 560 * s))
    arrow.line(to: NSPoint(x: 467 * s, y: 560 * s))
    arrow.line(to: NSPoint(x: 467 * s, y: 690 * s))
    arrow.line(to: NSPoint(x: 384 * s, y: 690 * s))
    arrow.close()
    NSColor(calibratedRed: 1, green: 0.85, blue: 0.35, alpha: 1).setFill()
    arrow.fill()

    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

var images: [[String: String]] = []
for points in [16, 32, 128, 256, 512] {
    for scale in [1, 2] {
        let pixels = points * scale
        let name = "icon_\(points)x\(points)\(scale == 2 ? "@2x" : "").png"
        try draw(size: CGFloat(pixels)).write(to: output.appendingPathComponent(name))
        images.append(["idiom": "mac", "size": "\(points)x\(points)", "scale": "\(scale)x", "filename": name])
    }
}
let contents: [String: Any] = ["images": images, "info": ["version": 1, "author": "xcode"]]
let json = try JSONSerialization.data(withJSONObject: contents, options: [.prettyPrinted, .sortedKeys])
try json.write(to: output.appendingPathComponent("Contents.json"))
let catalog = output.deletingLastPathComponent().appendingPathComponent("Contents.json")
try #"{ "info" : { "author" : "xcode", "version" : 1 } }"#.write(to: catalog, atomically: true, encoding: .utf8)
print("Wrote \(images.count) icon sizes to \(output.path)")

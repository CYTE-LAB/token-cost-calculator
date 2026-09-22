import AppKit
import Foundation

let outputDirectory = URL(fileURLWithPath: CommandLine.arguments.dropFirst().first ?? "TokenCostCalc/Resources")
    .appendingPathComponent("AppIcon.iconset", isDirectory: true)
let orange = NSColor(red: 1.0, green: 0.31, blue: 0.0, alpha: 1.0)

let specifications: [(name: String, pixels: Int)] = [
    ("icon_16x16.png", 16),
    ("icon_16x16@2x.png", 32),
    ("icon_32x32.png", 32),
    ("icon_32x32@2x.png", 64),
    ("icon_128x128.png", 128),
    ("icon_128x128@2x.png", 256),
    ("icon_256x256.png", 256),
    ("icon_256x256@2x.png", 512),
    ("icon_512x512.png", 512),
    ("icon_512x512@2x.png", 1024)
]

func makeIcon(pixels: Int) -> NSImage? {
    let size = NSSize(width: pixels, height: pixels)
    let image = NSImage(size: size)

    image.lockFocus()
    defer { image.unlockFocus() }

    NSGraphicsContext.current?.imageInterpolation = .high
    let canvas = NSRect(origin: .zero, size: size)
    let inset = max(1.0, CGFloat(pixels) * 0.075)
    let cornerRadius = CGFloat(pixels) * 0.225
    let backgroundRect = canvas.insetBy(dx: inset, dy: inset)

    orange.setFill()
    NSBezierPath(roundedRect: backgroundRect, xRadius: cornerRadius, yRadius: cornerRadius).fill()

    guard let baseSymbol = NSImage(
        systemSymbolName: "dollarsign.ring.dashed",
        accessibilityDescription: "Token Cost Calc"
    ) else {
        fputs("Unable to load the required SF Symbol.\n", stderr)
        return nil
    }

    let symbolPointSize = CGFloat(pixels) * 0.58
    let configuration = NSImage.SymbolConfiguration(pointSize: symbolPointSize, weight: .medium)
    let symbol = baseSymbol.withSymbolConfiguration(configuration) ?? baseSymbol
    symbol.isTemplate = false

    let symbolSize = symbol.size
    let symbolRect = NSRect(
        x: (size.width - symbolSize.width) / 2,
        y: (size.height - symbolSize.height) / 2,
        width: symbolSize.width,
        height: symbolSize.height
    )

    NSColor.white.set()
    symbol.draw(in: symbolRect, from: .zero, operation: .sourceOver, fraction: 1.0)
    return image
}

try FileManager.default.createDirectory(at: outputDirectory, withIntermediateDirectories: true)

for specification in specifications {
    guard let image = makeIcon(pixels: specification.pixels),
          let tiffData = image.tiffRepresentation,
          let bitmap = NSBitmapImageRep(data: tiffData),
          let pngData = bitmap.representation(using: .png, properties: [:]) else {
        fatalError("Unable to generate \(specification.name).")
    }

    try pngData.write(to: outputDirectory.appendingPathComponent(specification.name))
}

print("Generated \(specifications.count) icon renditions in \(outputDirectory.path)")

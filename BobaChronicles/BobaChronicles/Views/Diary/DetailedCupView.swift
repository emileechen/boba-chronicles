import SwiftUI

/// Style B — Detailed Cup for the detail view.
/// Full-size cup with all five visual components rendered with care.
struct DetailedCupView: View {
    let entry: DrinkEntry

    private var drinkColor: Color { Drinks.color(for: entry.drink) }
    private var strawColor: Color { Stores.color(for: entry.store) }
    private var hasDairy: Bool { entry.dairy != nil }

    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            if entry.temp == .hot {
                drawHotCup(context: context, w: w, h: h)
            } else {
                drawIcedCup(context: context, w: w, h: h)
            }
        }
    }

    // MARK: - Iced Cup

    private func drawIcedCup(context: GraphicsContext, w: CGFloat, h: CGFloat) {
        let cupTop: CGFloat = 0.18
        let cupBottom: CGFloat = 0.88
        let taper: CGFloat = 0.06

        // Cup body
        let cupPath = Path { p in
            p.move(to: CGPoint(x: w * 0.15, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.85, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * (0.85 - taper), y: h * cupBottom))
            p.addCurve(
                to: CGPoint(x: w * (0.15 + taper), y: h * cupBottom),
                control1: CGPoint(x: w * 0.55, y: h * (cupBottom + 0.03)),
                control2: CGPoint(x: w * 0.45, y: h * (cupBottom + 0.03))
            )
            p.closeSubpath()
        }

        // Clear cup with slight blue tint
        context.fill(cupPath, with: .color(Color(hex: "d4e4ed").opacity(0.25)))

        // Liquid fill
        let liquidTop: CGFloat = entry.garnish != nil ? 0.26 : 0.30
        let liquidPath = liquidFillPath(w: w, h: h, top: liquidTop, bottom: cupBottom - 0.02, taper: taper, cupTop: cupTop, cupBottom: cupBottom)
        let liquidOpacity: Double = hasDairy ? 0.92 : 0.65
        context.fill(liquidPath, with: .color(drinkColor.opacity(liquidOpacity)))

        // Milk layer for layered drinks
        if isLayeredDrink {
            let milkTop = cupBottom - 0.18
            let milkPath = liquidFillPath(w: w, h: h, top: milkTop, bottom: cupBottom - 0.02, taper: taper, cupTop: cupTop, cupBottom: cupBottom)
            context.fill(milkPath, with: .color(Color(hex: "fefcf6").opacity(0.4)))
        }

        // Wavy surface
        let surfaceY = h * liquidTop
        let wavePath = Path { p in
            let leftX = w * (0.17 + taper * (liquidTop - cupTop) / (cupBottom - cupTop))
            let rightX = w * (0.83 - taper * (liquidTop - cupTop) / (cupBottom - cupTop))
            p.move(to: CGPoint(x: leftX, y: surfaceY))
            let mid = (leftX + rightX) / 2
            p.addCurve(
                to: CGPoint(x: rightX, y: surfaceY),
                control1: CGPoint(x: leftX + (mid - leftX) * 0.5, y: surfaceY - h * 0.012),
                control2: CGPoint(x: mid + (rightX - mid) * 0.5, y: surfaceY + h * 0.012)
            )
        }
        context.stroke(wavePath, with: .color(drinkColor.opacity(0.5)), lineWidth: 1.5)

        // Ice cubes
        drawIceCubes(context: context, w: w, h: h, topY: liquidTop + 0.04, bottomY: liquidTop + 0.25, taper: taper, cupTop: cupTop, cupBottom: cupBottom)

        // Toppings at bottom
        drawDetailedToppings(context: context, w: w, h: h, bottomY: cupBottom - 0.06, taper: taper, cupTop: cupTop, cupBottom: cupBottom)

        // Garnish
        if let garnish = entry.garnish, let config = Garnishes.config(for: garnish) {
            drawGarnish(context: context, w: w, h: h, config: config, cupTop: cupTop, taper: taper, cupBottom: cupBottom)
        }

        // Lid
        let lidRect = CGRect(x: w * 0.1, y: h * (cupTop - 0.035), width: w * 0.8, height: h * 0.05)
        let lidPath = Path(roundedRect: lidRect, cornerRadius: w * 0.02)
        context.fill(lidPath, with: .color(Color(hex: "3B3B3B")))

        // Straw
        let hasThickStraw = !entry.toppings.isEmpty
        let strawW: CGFloat = hasThickStraw ? w * 0.06 : w * 0.035
        let strawCenterX = w * 0.58
        let strawPath = Path { p in
            p.move(to: CGPoint(x: strawCenterX - strawW / 2, y: 0))
            p.addLine(to: CGPoint(x: strawCenterX + strawW / 2, y: 0))
            p.addLine(to: CGPoint(x: strawCenterX + strawW / 2 - w * 0.005, y: h * (cupTop + 0.05)))
            p.addLine(to: CGPoint(x: strawCenterX - strawW / 2 - w * 0.005, y: h * (cupTop + 0.05)))
            p.closeSubpath()
        }
        context.fill(strawPath, with: .color(strawColor))

        // Cup outline
        context.stroke(cupPath, with: .color(Color(hex: "3B3B3B").opacity(0.3)), lineWidth: 1)
    }

    // MARK: - Hot Cup

    private func drawHotCup(context: GraphicsContext, w: CGFloat, h: CGFloat) {
        let cupTop: CGFloat = 0.22
        let cupBottom: CGFloat = 0.88

        let cupPath = Path { p in
            p.move(to: CGPoint(x: w * 0.2, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.8, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.77, y: h * cupBottom))
            p.addCurve(
                to: CGPoint(x: w * 0.23, y: h * cupBottom),
                control1: CGPoint(x: w * 0.55, y: h * (cupBottom + 0.02)),
                control2: CGPoint(x: w * 0.45, y: h * (cupBottom + 0.02))
            )
            p.closeSubpath()
        }

        context.fill(cupPath, with: .color(Color(hex: "e8ddd0").opacity(0.4)))

        let liquidTop: CGFloat = 0.30
        let liquidPath = Path { p in
            p.move(to: CGPoint(x: w * 0.22, y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * 0.78, y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * 0.77, y: h * (cupBottom - 0.02)))
            p.addLine(to: CGPoint(x: w * 0.23, y: h * (cupBottom - 0.02)))
            p.closeSubpath()
        }
        context.fill(liquidPath, with: .color(drinkColor.opacity(hasDairy ? 0.92 : 0.65)))

        // Steam
        for i in 0..<3 {
            let cx = w * (0.32 + CGFloat(i) * 0.18)
            let steamPath = Path { p in
                p.move(to: CGPoint(x: cx, y: h * 0.18))
                p.addQuadCurve(
                    to: CGPoint(x: cx + w * 0.03, y: h * 0.06),
                    control: CGPoint(x: cx + w * 0.06, y: h * 0.12)
                )
                p.addQuadCurve(
                    to: CGPoint(x: cx - w * 0.01, y: h * 0.0),
                    control: CGPoint(x: cx - w * 0.03, y: h * 0.03)
                )
            }
            context.stroke(steamPath, with: .color(Color.white.opacity(0.25)), lineWidth: 1.5)
        }

        // Toppings
        drawDetailedToppings(context: context, w: w, h: h, bottomY: cupBottom - 0.06, taper: 0.02, cupTop: cupTop, cupBottom: cupBottom)

        context.stroke(cupPath, with: .color(Color(hex: "3B3B3B").opacity(0.3)), lineWidth: 1)
    }

    // MARK: - Helpers

    private var isLayeredDrink: Bool {
        let name = entry.drink.lowercased()
        return name.contains("matcha") || name.contains("thai") || name.contains("latte")
    }

    private func liquidFillPath(w: CGFloat, h: CGFloat, top: CGFloat, bottom: CGFloat, taper: CGFloat, cupTop: CGFloat, cupBottom: CGFloat) -> Path {
        Path { p in
            let topProgress = (top - cupTop) / (cupBottom - cupTop)
            let botProgress = (bottom - cupTop) / (cupBottom - cupTop)
            let leftTop = 0.17 + taper * topProgress
            let rightTop = 0.83 - taper * topProgress
            let leftBot = 0.17 + taper * botProgress
            let rightBot = 0.83 - taper * botProgress
            p.move(to: CGPoint(x: w * leftTop, y: h * top))
            p.addLine(to: CGPoint(x: w * rightTop, y: h * top))
            p.addLine(to: CGPoint(x: w * rightBot, y: h * bottom))
            p.addLine(to: CGPoint(x: w * leftBot, y: h * bottom))
            p.closeSubpath()
        }
    }

    private func drawIceCubes(context: GraphicsContext, w: CGFloat, h: CGFloat, topY: CGFloat, bottomY: CGFloat, taper: CGFloat, cupTop: CGFloat, cupBottom: CGFloat) {
        let count: Int
        switch entry.iceLevel {
        case .none: return
        case .light: count = 3
        case .regular: count = 5
        case .extra: count = 8
        }

        let iceColor = Color(hex: "d4e8f0").opacity(0.5)
        let cubeSize = w * 0.07
        let seed = entry.id.hashValue

        for i in 0..<count {
            let hash = seed &+ i &* 2654435761
            let normalizedHash = Double(abs(hash) % 1000) / 1000.0
            let yProgress = topY + (bottomY - topY) * CGFloat(normalizedHash)
            let xRange = 0.25 + taper * (yProgress - cupTop) / (cupBottom - cupTop)
            let hash2 = seed &+ (i &+ 7) &* 2654435761
            let normalizedHash2 = Double(abs(hash2) % 1000) / 1000.0
            let x = w * (xRange + CGFloat(normalizedHash2) * (1 - 2 * xRange))
            let y = h * yProgress

            let rotation = Angle.degrees(Double(abs(hash) % 30) - 15)
            let rect = CGRect(x: x - cubeSize / 2, y: y - cubeSize / 2, width: cubeSize, height: cubeSize)

            var ctx = context
            ctx.translateBy(x: x, y: y)
            ctx.rotate(by: rotation)
            ctx.translateBy(x: -x, y: -y)

            let cubePath = Path(roundedRect: rect, cornerRadius: cubeSize * 0.2)
            ctx.fill(cubePath, with: .color(iceColor))
            ctx.stroke(cubePath, with: .color(Color.white.opacity(0.3)), lineWidth: 0.5)
        }
    }

    private func drawDetailedToppings(context: GraphicsContext, w: CGFloat, h: CGFloat, bottomY: CGFloat, taper: CGFloat, cupTop: CGFloat, cupBottom: CGFloat) {
        guard !entry.toppings.isEmpty else { return }

        let configs = entry.toppings.compactMap { topping -> (ToppingEntry, ToppingConfig)? in
            guard let config = Toppings.config(for: topping.name) else { return nil }
            return (topping, config)
        }

        let dotSize = w * 0.055
        let baseY = h * bottomY
        let seed = entry.id.hashValue

        var idx = 0
        for (topping, config) in configs {
            let count = topping.quantity == .light ? 3 : 6
            for j in 0..<count {
                let hash = seed &+ idx &* 2654435761
                let normalizedHash = Double(abs(hash) % 1000) / 1000.0
                let yOff = -CGFloat(normalizedHash) * h * 0.08
                let hash2 = seed &+ (idx &+ 3) &* 2654435761
                let normalizedHash2 = Double(abs(hash2) % 1000) / 1000.0
                let xOff = (CGFloat(normalizedHash2) - 0.5) * w * 0.4

                let x = w * 0.5 + xOff
                let y = baseY + yOff

                let rect = CGRect(x: x - dotSize / 2, y: y - dotSize / 2, width: dotSize, height: dotSize)
                switch config.shape {
                case .circle:
                    context.fill(Path(ellipseIn: rect), with: .color(config.color.opacity(config.opacity)))
                case .square:
                    context.fill(Path(roundedRect: rect, cornerRadius: dotSize * 0.15), with: .color(config.color.opacity(config.opacity)))
                case .rectangle:
                    let r = CGRect(x: rect.minX, y: rect.minY + dotSize * 0.1, width: dotSize * 1.2, height: dotSize * 0.8)
                    context.fill(Path(roundedRect: r, cornerRadius: dotSize * 0.1), with: .color(config.color.opacity(config.opacity)))
                }
                idx += 1
            }
        }
    }

    private func drawGarnish(context: GraphicsContext, w: CGFloat, h: CGFloat, config: GarnishConfig, cupTop: CGFloat, taper: CGFloat, cupBottom: CGFloat) {
        let foamTop: CGFloat = cupTop + 0.02
        let foamBottom: CGFloat = cupTop + 0.10

        // Foamy shape with curved top
        let foamPath = Path { p in
            let leftX = w * 0.16
            let rightX = w * 0.84
            let bottomLeftX = w * (0.17 + taper * (foamBottom - cupTop) / (cupBottom - cupTop))
            let bottomRightX = w * (0.83 - taper * (foamBottom - cupTop) / (cupBottom - cupTop))

            p.move(to: CGPoint(x: leftX, y: h * foamTop))
            // Bubbly top edge
            let steps = 6
            for i in 0..<steps {
                let t0 = CGFloat(i) / CGFloat(steps)
                let t1 = CGFloat(i + 1) / CGFloat(steps)
                let x0 = leftX + (rightX - leftX) * t0
                let x1 = leftX + (rightX - leftX) * t1
                let bulge: CGFloat = (i % 2 == 0) ? -h * 0.015 : -h * 0.008
                p.addQuadCurve(
                    to: CGPoint(x: x1, y: h * foamTop),
                    control: CGPoint(x: (x0 + x1) / 2, y: h * foamTop + bulge)
                )
            }
            p.addLine(to: CGPoint(x: bottomRightX, y: h * foamBottom))
            p.addLine(to: CGPoint(x: bottomLeftX, y: h * foamBottom))
            p.closeSubpath()
        }
        context.fill(foamPath, with: .color(config.color.opacity(0.85)))
    }
}

#Preview {
    let entry = DrinkEntry(
        id: UUID(),
        date: Date(),
        drink: "Black Milk Tea",
        specialtyName: nil,
        temp: .iced,
        iceLevel: .regular,
        store: "Gong Cha Beaverton",
        storeBrandId: "brand-gong-cha",
        toppings: [
            ToppingEntry(name: "Tapioca", quantity: .regular),
            ToppingEntry(name: "Grass Jelly", quantity: .light)
        ],
        garnish: "Sea Salt Cheese Foam",
        dairy: "Whole",
        sweetness: 50,
        price: 6.50,
        rating: 4,
        size: "Large",
        orderNotes: nil,
        notes: nil
    )

    DetailedCupView(entry: entry)
        .frame(width: 180, height: 260)
        .padding()
        .background(.black)
}

import SwiftUI

/// Style A — Flat Icon for calendar grid cells.
/// Compact boba cup (~32-48pt) with colored liquid, straw, and topping dots.
struct BobaCupIcon: View {
    let drinkColor: Color
    let strawColor: Color
    let toppings: [ToppingEntry]
    let garnish: String?
    let hasDairy: Bool
    let isHot: Bool

    init(entry: DrinkEntry) {
        self.drinkColor = Drinks.color(for: entry.drink)
        self.strawColor = Stores.color(for: entry.store)
        self.toppings = entry.toppings
        self.garnish = entry.garnish
        self.hasDairy = entry.dairy != nil
        self.isHot = entry.temp == .hot
    }

    init(drinkColor: Color, strawColor: Color, toppings: [ToppingEntry] = [], garnish: String? = nil, hasDairy: Bool = true, isHot: Bool = false) {
        self.drinkColor = drinkColor
        self.strawColor = strawColor
        self.toppings = toppings
        self.garnish = garnish
        self.hasDairy = hasDairy
        self.isHot = isHot
    }

    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            if isHot {
                drawHotCup(context: context, w: w, h: h)
            } else {
                drawIcedCup(context: context, w: w, h: h)
            }
        }
    }

    private func drawIcedCup(context: GraphicsContext, w: CGFloat, h: CGFloat) {
        let cupTop: CGFloat = 0.22
        let cupBottom: CGFloat = 0.92
        let taperInset: CGFloat = 0.08

        // Cup body (tapered trapezoid)
        let cupPath = Path { p in
            p.move(to: CGPoint(x: w * 0.1, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.9, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * (0.9 - taperInset), y: h * cupBottom))
            p.addLine(to: CGPoint(x: w * (0.1 + taperInset), y: h * cupBottom))
            p.closeSubpath()
        }

        // Cup body fill (light blue tint for the clear cup)
        context.fill(cupPath, with: .color(Color(hex: "d4e4ed").opacity(0.3)))

        // Liquid fill (slightly inset from cup edges)
        let liquidTop: CGFloat = garnish != nil ? 0.28 : 0.32
        let liquidPath = Path { p in
            let topInset: CGFloat = 0.12
            let botInset: CGFloat = 0.12 + taperInset
            let lerpTop = lerp(cupTop, cupBottom, t: (liquidTop - cupTop) / (cupBottom - cupTop))
            let _ = lerpTop
            p.move(to: CGPoint(x: w * (topInset + taperInset * (liquidTop - cupTop) / (cupBottom - cupTop)), y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * (1 - topInset - taperInset * (liquidTop - cupTop) / (cupBottom - cupTop)), y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * (1 - botInset), y: h * (cupBottom - 0.02)))
            p.addLine(to: CGPoint(x: w * botInset, y: h * (cupBottom - 0.02)))
            p.closeSubpath()
        }

        let liquidOpacity: Double = hasDairy ? 0.95 : 0.7
        context.fill(liquidPath, with: .color(drinkColor.opacity(liquidOpacity)))

        // Garnish layer (foam on top of liquid)
        if let garnish = garnish, let config = Garnishes.config(for: garnish) {
            let foamPath = Path { p in
                let fTop: CGFloat = 0.25
                let fBot: CGFloat = 0.35
                let insetTop = 0.12 + taperInset * (fTop - cupTop) / (cupBottom - cupTop)
                let insetBot = 0.12 + taperInset * (fBot - cupTop) / (cupBottom - cupTop)
                p.move(to: CGPoint(x: w * insetTop, y: h * fTop))
                p.addLine(to: CGPoint(x: w * (1 - insetTop), y: h * fTop))
                p.addLine(to: CGPoint(x: w * (1 - insetBot), y: h * fBot))
                p.addLine(to: CGPoint(x: w * insetBot, y: h * fBot))
                p.closeSubpath()
            }
            context.fill(foamPath, with: .color(config.color.opacity(0.9)))
        }

        // Topping dots at cup bottom
        drawToppings(context: context, w: w, h: h, bottomY: cupBottom - 0.04)

        // Lid (dark rectangle at top of cup)
        let lidPath = Path { p in
            p.addRoundedRect(
                in: CGRect(x: w * 0.05, y: h * (cupTop - 0.04), width: w * 0.9, height: h * 0.06),
                cornerSize: CGSize(width: w * 0.02, height: h * 0.01)
            )
        }
        context.fill(lidPath, with: .color(Color(hex: "3B3B3B")))

        // Straw (angled line from lid)
        let hasThickStraw = !toppings.isEmpty
        let strawWidth: CGFloat = hasThickStraw ? w * 0.09 : w * 0.05
        let strawPath = Path { p in
            let cx = w * 0.55
            let topY = h * 0.0
            let botY = h * (cupTop + 0.02)
            p.move(to: CGPoint(x: cx - strawWidth / 2, y: topY))
            p.addLine(to: CGPoint(x: cx + strawWidth / 2, y: topY))
            p.addLine(to: CGPoint(x: cx + strawWidth / 2 - w * 0.01, y: botY))
            p.addLine(to: CGPoint(x: cx - strawWidth / 2 - w * 0.01, y: botY))
            p.closeSubpath()
        }
        context.fill(strawPath, with: .color(strawColor))

        // Cup outline
        context.stroke(cupPath, with: .color(Color(hex: "3B3B3B").opacity(0.4)), lineWidth: 0.5)
    }

    private func drawHotCup(context: GraphicsContext, w: CGFloat, h: CGFloat) {
        let cupTop: CGFloat = 0.25
        let cupBottom: CGFloat = 0.92

        // Hot cup (more upright, ceramic-like)
        let cupPath = Path { p in
            p.move(to: CGPoint(x: w * 0.15, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.85, y: h * cupTop))
            p.addLine(to: CGPoint(x: w * 0.82, y: h * cupBottom))
            p.addLine(to: CGPoint(x: w * 0.18, y: h * cupBottom))
            p.closeSubpath()
        }

        context.fill(cupPath, with: .color(Color(hex: "e8ddd0").opacity(0.5)))

        // Liquid fill
        let liquidTop: CGFloat = 0.32
        let liquidPath = Path { p in
            p.move(to: CGPoint(x: w * 0.17, y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * 0.83, y: h * liquidTop))
            p.addLine(to: CGPoint(x: w * 0.82, y: h * (cupBottom - 0.02)))
            p.addLine(to: CGPoint(x: w * 0.18, y: h * (cupBottom - 0.02)))
            p.closeSubpath()
        }

        let liquidOpacity: Double = hasDairy ? 0.95 : 0.7
        context.fill(liquidPath, with: .color(drinkColor.opacity(liquidOpacity)))

        // Topping dots
        drawToppings(context: context, w: w, h: h, bottomY: cupBottom - 0.04)

        // Steam wisps
        let steamColor = Color.white.opacity(0.3)
        for i in 0..<2 {
            let cx = w * (0.35 + CGFloat(i) * 0.3)
            let steamPath = Path { p in
                p.move(to: CGPoint(x: cx, y: h * 0.2))
                p.addQuadCurve(
                    to: CGPoint(x: cx + w * 0.04, y: h * 0.08),
                    control: CGPoint(x: cx + w * 0.08, y: h * 0.14)
                )
            }
            context.stroke(steamPath, with: .color(steamColor), lineWidth: 1.5)
        }

        context.stroke(cupPath, with: .color(Color(hex: "3B3B3B").opacity(0.4)), lineWidth: 0.5)
    }

    private func drawToppings(context: GraphicsContext, w: CGFloat, h: CGFloat, bottomY: CGFloat) {
        guard !toppings.isEmpty else { return }

        let toppingConfigs = toppings.compactMap { Toppings.config(for: $0.name) }
        guard !toppingConfigs.isEmpty else { return }

        // Arrange topping dots in a cluster at the bottom of the cup
        let dotSize: CGFloat = w * 0.09
        let centerX = w * 0.5
        let baseY = h * bottomY

        // Generate positions for topping dots
        var positions: [(CGFloat, CGFloat, ToppingConfig)] = []

        for (i, config) in toppingConfigs.enumerated() {
            let count = toppings[i].quantity == .light ? 2 : 4
            for j in 0..<count {
                let row = j / 3
                let col = j % 3
                let xOffset = CGFloat(col - 1) * dotSize * 1.3 + CGFloat(i) * dotSize * 0.4
                let yOffset = -CGFloat(row) * dotSize * 1.1
                positions.append((centerX + xOffset, baseY + yOffset, config))
            }
        }

        for (x, y, config) in positions {
            let rect = CGRect(x: x - dotSize / 2, y: y - dotSize / 2, width: dotSize, height: dotSize)
            switch config.shape {
            case .circle:
                let path = Path(ellipseIn: rect)
                context.fill(path, with: .color(config.color.opacity(config.opacity)))
            case .square:
                let path = Path(roundedRect: rect, cornerRadius: dotSize * 0.15)
                context.fill(path, with: .color(config.color.opacity(config.opacity)))
            case .rectangle:
                let rectShape = CGRect(x: rect.minX, y: rect.minY + dotSize * 0.15, width: dotSize, height: dotSize * 0.7)
                let path = Path(roundedRect: rectShape, cornerRadius: dotSize * 0.1)
                context.fill(path, with: .color(config.color.opacity(config.opacity)))
            }
        }
    }

    private func lerp(_ a: CGFloat, _ b: CGFloat, t: CGFloat) -> CGFloat {
        a + (b - a) * t
    }
}

#Preview {
    HStack(spacing: 12) {
        BobaCupIcon(
            drinkColor: Color(hex: "b8896d"),
            strawColor: Color(hex: "8B0000"),
            toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)],
            hasDairy: true
        )
        .frame(width: 32, height: 44)

        BobaCupIcon(
            drinkColor: Color(hex: "86945e"),
            strawColor: Color(hex: "4A7C59"),
            toppings: [],
            garnish: "Cheese Foam",
            hasDairy: true
        )
        .frame(width: 32, height: 44)

        BobaCupIcon(
            drinkColor: Color(hex: "f9a256"),
            strawColor: Color(hex: "F5A623"),
            toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)],
            hasDairy: false,
            isHot: true
        )
        .frame(width: 32, height: 44)
    }
    .padding()
    .background(.black)
}

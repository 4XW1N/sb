import SwiftUI

// MARK: - Design tokens (design.md — "Estilo de Elegância Espacial")

extension Color {
    // Raw palette tokens
    static let deepPurple   = Color(red: 0.216, green: 0.094, blue: 0.271) // #581845 — primary background surface
    static let spaceGray    = Color(red: 0.110, green: 0.110, blue: 0.118) // #1C1C1E — cinza espacial
    static let silver       = Color(red: 0.878, green: 0.878, blue: 0.878) // #E0E0E0 — prata
    static let paperWhite   = Color.white                                  // #FFFFFF — branco
    static let midnight     = Color(red: 0.000, green: 0.000, blue: 0.502) // #000080 — azul meia-noite
    static let starlight    = Color(red: 0.941, green: 0.918, blue: 0.839) // #F0EAD6 — luz estelar
    static let roseSand     = Color(red: 0.910, green: 0.765, blue: 0.729) // #E8C3BA — areia rosa (accent)
    static let productRed   = Color(red: 1.000, green: 0.231, blue: 0.188) // #FF3B30 — vermelho produto

    // MARK: - Semantic colors (fully adaptive light / dark — iOS 16 compatible)

    static let appBackground    = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 0.216, green: 0.094, blue: 0.271, alpha: 1) : UIColor(red: 0.941, green: 0.918, blue: 0.839, alpha: 1) }))
    static let cardBackground   = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 0.110, green: 0.110, blue: 0.118, alpha: 1) : UIColor(red: 1.000, green: 1.000, blue: 1.000, alpha: 1) }))
    static let elevatedCard     = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 0.110, green: 0.110, blue: 0.118, alpha: 0.80) : UIColor(red: 0.878, green: 0.878, blue: 0.878, alpha: 0.55) }))
    static let primaryText      = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 1.000, green: 1.000, blue: 1.000, alpha: 1) : UIColor(red: 0.110, green: 0.110, blue: 0.118, alpha: 1) }))
    static let secondaryText    = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 0.878, green: 0.878, blue: 0.878, alpha: 1) : UIColor(red: 0.000, green: 0.000, blue: 0.502, alpha: 0.70) }))
    static let accentText       = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 0.910, green: 0.765, blue: 0.729, alpha: 1) : UIColor(red: 0.216, green: 0.094, blue: 0.271, alpha: 1) }))
    static let borderColor      = Color(UIColor(dynamicProvider: { $0.userInterfaceStyle == .dark ? UIColor(red: 1.000, green: 1.000, blue: 1.000, alpha: 0.14) : UIColor(red: 0.878, green: 0.878, blue: 0.878, alpha: 0.45) }))
    static let destructiveText  = Color(red: 1.000, green: 0.231, blue: 0.188)
}

// MARK: - Shapes (rounded token scale: sm 12 / md 24 / lg 36)

extension CGFloat {
    static let radiusSm: CGFloat = 12
    static let radiusMd: CGFloat = 24
    static let radiusLg: CGFloat = 36
}

// MARK: - Typography (-apple-system / San Francisco)

extension Font {
    static let display = Font.system(size: 34, weight: .bold, design: .default)
    static let h1      = Font.system(size: 24, weight: .semibold, design: .default)
    static let body16  = Font.system(size: 16, weight: .regular, design: .default)
    static let caption = Font.system(size: 14, weight: .medium, design: .default)
    static let small   = Font.system(size: 13, weight: .regular, design: .default)
}

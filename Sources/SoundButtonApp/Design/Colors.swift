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

    // MARK: - Semantic colors (fully adaptive light / dark)

    static let appBackground    = Color(light: starlight, dark: deepPurple)
    static let cardBackground   = Color(light: paperWhite, dark: spaceGray)
    static let elevatedCard     = Color(light: silver.opacity(0.55), dark: spaceGray.opacity(0.80))
    static let primaryText      = Color(light: spaceGray, dark: paperWhite)
    static let secondaryText    = Color(light: midnight.opacity(0.70), dark: silver)
    static let accentText       = Color(light: deepPurple, dark: roseSand)
    static let borderColor      = Color(light: silver.opacity(0.45), dark: paperWhite.opacity(0.14))
    static let destructiveText  = Color(light: productRed, dark: productRed)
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

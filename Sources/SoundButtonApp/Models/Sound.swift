import Foundation
import SwiftUI
import AVFoundation

struct Sound: Identifiable, Equatable {
    let id: UUID
    /// Human-visible label
    let title: String
    /// SF Symbol name (no emojis, per design system)
    let systemSymbol: String
    /// Accent color used for the button's icon / border
    let color: Color
    /// How the sound is synthesized — no audio assets required
    let type: SoundType
}

enum SoundType: Equatable {
    case tone(frequency: Double, duration: Double)
    case chord(frequencies: [Double], duration: Double)
    case sweep(from: Double, to: Double, duration: Double)
    case noise(duration: Double)
}

extension Sound {
    static let defaults: [Sound] = [
        Sound(
            id: UUID(), title: "Boom",
            systemSymbol: "speaker.wave.3.fill",
            color: .roseSand,
            type: .chord(frequencies: [55, 110, 165], duration: 0.7)
        ),
        Sound(
            id: UUID(), title: "Click",
            systemSymbol: "cursor.click",
            color: .silver,
            type: .noise(duration: 0.04)
        ),
        Sound(
            id: UUID(), title: "Ding",
            systemSymbol: "bell.fill",
            color: .accentRose,
            type: .chord(frequencies: [659.25, 783.99, 987.77], duration: 0.6)
        ),
        Sound(
            id: UUID(), title: "Chime",
            systemSymbol: "wind",
            color: .secondarySilver,
            type: .chord(frequencies: [523.25, 659.25, 783.99], duration: 0.9)
        ),
        Sound(
            id: UUID(), title: "Buzz",
            systemSymbol: "waveform.circle.fill",
            color: .silver,
            type: .noise(duration: 0.35)
        ),
        Sound(
            id: UUID(), title: "Alert",
            systemSymbol: "exclamationmark.triangle.fill",
            color: .productRed,
            type: .sweep(from: 800, to: 1450, duration: 0.5)
        ),
        Sound(
            id: UUID(), title: "Ping",
            systemSymbol: "dot.radiowaves.left.and.right",
            color: .accentRose,
            type: .tone(frequency: 1046.50, duration: 0.3)
        ),
        Sound(
            id: UUID(), title: "Drum",
            systemSymbol: "drums.fill",
            color: .midnight,
            type: .chord(frequencies: [65, 130], duration: 0.55)
        ),
    ]
}

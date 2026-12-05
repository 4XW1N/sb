import Foundation
import SwiftUI

/// Voice-changing playback effects applied through AVAudioEngine.
enum VoiceEffect: String, CaseIterable, Identifiable {
    case normal   = "Normal"
    case chipmunk = "Chipmunk"
    case deep     = "Deep"
    case robot    = "Robot"
    case echo     = "Echo"
    case reverb   = "Reverb"

    var id: String { rawValue }

    var systemSymbol: String {
        switch self {
        case .normal:   return "waveform"
        case .chipmunk: return "hare.fill"
        case .deep:     return "tortoise.fill"
        case .robot:    return "cpu.fill"
        case .echo:     return "arrow.triangle.branch"
        case .reverb:   return "house.fill"
        }
    }

    var color: Color {
        switch self {
        case .normal:   return .silver
        case .chipmunk: return .roseSand
        case .deep:     return .deepPurple
        case .robot:    return .midnight
        case .echo:     return .roseSand
        case .reverb:   return .deepPurple
        }
    }
}

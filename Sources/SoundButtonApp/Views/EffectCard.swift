import SwiftUI

/// Selectable voice-effect chip used in the Voice Changer tab.
struct EffectCard: View {
    let effect: VoiceEffect
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: effect.systemSymbol)
                    .font(.system(size: 26, weight: .medium))
                    .symbolRenderingMode(.hierarchical)
                    .foregroundColor(
                        isSelected
                        ? Color(light: Color.deepPurple, dark: Color.roseSand)
                        : Color.primaryText
                    )

                Text(effect.rawValue)
                    .font(.system(size: 14, weight: .semibold, design: .default))
                    .foregroundColor(Color.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(width: 92, height: 112)
            .background(isSelected ? Color.roseSand : Color.cardBackground)
            .overlay(
                RoundedRectangle(cornerRadius: .radiusSm, style: .continuous)
                    .stroke(Color.borderColor, lineWidth: 1.5)
            )
            .cornerRadius(.radiusSm, style: .continuous)
            .shadow(color: Color.black.opacity(0.14), radius: 8, x: 0, y: 4)
            .scaleEffect(isSelected ? 0.96 : 1.0)
            .animation(.easeOut(duration: 0.16), value: isSelected)
        }
        .buttonStyle(.plain)
    }
}

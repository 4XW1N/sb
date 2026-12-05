import SwiftUI

/// A single tactile soundboard button.
struct SoundButton: View {
    let sound: Sound
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    @State private var isPressed = false

    private var isPad: Bool { horizontalSizeClass == .regular }

    var body: some View {
        Button {
            Haptics.tap(.light)
            AudioManager.shared.playSound(SoundGenerator.shared.buffer(for: sound))
        } label: {
            VStack(spacing: 12) {
                Image(systemName: sound.systemSymbol)
                    .font(.system(size: isPad ? 32 : 24, weight: .medium))
                    .foregroundColor(sound.color)
                    .symbolRenderingMode(.hierarchical)

                Text(sound.title)
                    .font(.system(size: isPad ? 17 : 15, weight: .semibold, design: .default))
                    .foregroundColor(Color.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity, minHeight: isPad ? 132 : 100)
            .background(Color.cardBackground)
            .overlay(
                RoundedRectangle(cornerRadius: .radiusSm, style: .continuous)
                    .stroke(sound.color.opacity(isPressed ? 0.85 : 0.30), lineWidth: isPressed ? 2.5 : 1.5)
            )
            .cornerRadius(.radiusSm, style: .continuous)
            .shadow(color: Color.black.opacity(0.18), radius: isPad ? 16 : 10, x: 0, y: 6)
            .scaleEffect(isPressed ? 0.94 : 1.0)
            .animation(.spring(response: 0.22, dampingFraction: 0.72), value: isPressed)
        }
        .buttonStyle(.plain)
        .onPress(
            onPress: { isPressed = true },
            onRelease: { isPressed = false }
        )
    }
}
